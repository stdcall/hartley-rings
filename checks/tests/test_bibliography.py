"""Compile bibliography entries before and after changing their BibLaTeX
data, and check the spacing of the printed list."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

import fitz

ROOT = Path(__file__).resolve().parents[2]
SAMPLE = (
    '#import "content/book-style.typ": book-style\n'
    '#import "content/bibliography-style.typ": bib-item\n'
    '#show: book-style\n'
    '#set page(header: none, footer: none)\n'
    'A mention of [@bib:Samuel1968].\n\n'
    '#bib-item(key: "Halmos1960") <bib:Halmos1960>\n'
    '#bib-item(key: "Samuel1968") <bib:Samuel1968>\n')


class BibliographySource(unittest.TestCase):
    def compile(self, root, name):
        result = subprocess.run([
            'typst', 'compile', '--root', str(root), '--ignore-system-fonts',
            '--font-path', str(root / 'assets/fonts'), str(root / 'sample.typ'),
            str(root / name)], capture_output=True, text=True)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stderr, '', result.stderr)
        doc = fitz.open(root / name)
        text = ' '.join(' '.join(p.get_text().split()) for p in doc)
        # A DOI may break after «/» (a zero-width space, bibliography-style.typ).
        text = text.replace('​ ', '').replace('​', '')
        # A word hyphenated at a line end (a soft hyphen); the word joiner
        # after an en dash (no line break inside «945–952», book-style.typ).
        text = text.replace(chr(0xAD) + ' ', '').replace(chr(0x2060), '')
        links = {link['uri'] for page in doc for link in page.get_links()
                 if 'uri' in link}
        return doc, text, links

    def test_bib_changes_reach_printed_text_and_links(self):
        with tempfile.TemporaryDirectory(prefix='hartley-bib-',
                                         dir='/tmp') as tmp:
            root = Path(tmp)
            shutil.copytree(ROOT / 'content', root / 'content')
            shutil.copytree(ROOT / 'assets/fonts', root / 'assets/fonts')
            original = (ROOT / 'references.bib').read_text()
            (root / 'references.bib').write_text(original)
            (root / 'sample.typ').write_text(SAMPLE)

            doc, before, _ = self.compile(root, 'before.pdf')
            # The names are set in small capitals (their text is lowercase).
            self.assertRegex(before.lower(),
                             r'2\.\s*samuel, p\. \(1968\)\. unique '
                             r'factorization, american mathematical monthly,'
                             r' 75 pp\. 945–952\.')
            # The mention gives the entry its page and a link back to it.
            self.assertRegex(before, r'945–952\.( doi:\S+)? \[1\]')
            # Spacing measured on the printed list (p. 205): lines of an
            # entry 10pt apart, the next entry 22.4pt below its last line.
            spans = [line['spans'][0] for block in
                     doc[0].get_text('dict')['blocks']
                     for line in block.get('lines', [])
                     if line['spans'][0]['size'] > 9]
            ys = sorted({round(s['origin'][1], 1) for s in spans})
            gaps = [round(b - a, 1) for a, b in zip(ys, ys[1:])]
            self.assertTrue(all(abs(g - 10) < 0.6 or abs(g - 22.4) < 0.6
                                for g in gaps[1:]), gaps)

            # Only the bibliographic data changes between compilations.
            record = re.search(r'@article\{Samuel1968,.*?\n\}', original,
                               re.S).group()
            changed = (record
                       .replace('{Unique Factorization}',
                                '{Bibliography mutation probe}')
                       .replace('{American Mathematical Monthly}',
                                '{Journal mutation probe}')
                       .replace('{945--952}', '{9001--9002}'))
            changed = re.sub(r'\n\}$',
                             ',\n  doi = {10.1234/mutation-probe},\n}',
                             changed)
            changed = re.sub(r'doi = \{[^}]*\},\n(.*doi = )', r'\1', changed,
                             flags=re.S)
            (root / 'references.bib').write_text(
                original.replace(record, changed))
            _, after, links = self.compile(root, 'after.pdf')
            self.assertIn('Bibliography mutation probe', after)
            self.assertIn('Journal mutation probe', after)
            self.assertIn('9001–9002', after)
            self.assertNotIn('945–952', after)
            self.assertIn('https://doi.org/10.1234/mutation-probe', links)

    def test_entries_match_literal_labels_and_bib_keys(self):
        source = (ROOT / 'content/80-bibliography.typ').read_text()
        entries = re.findall(
            r'#bib-item\(key: "([A-Za-z][A-Za-z0-9]*)"\)\s*'
            r'<bib:([A-Za-z][A-Za-z0-9]*)>', source)
        self.assertTrue(entries)
        self.assertEqual(len(entries), source.count('#bib-item('))
        self.assertTrue(all(key == label for key, label in entries))
        keys = [key for key, _ in entries]
        bib = (ROOT / 'references.bib').read_text()
        bib_keys = re.findall(r'^@\w+\{(\w+),$', bib, re.MULTILINE)
        self.assertCountEqual(keys, bib_keys)


if __name__ == '__main__':
    unittest.main()
