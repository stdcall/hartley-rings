"""Verify that an inserted statement, exercise, Ring Example or display
changes both the printed numbers and the references to them."""
from pathlib import Path
import subprocess
import tempfile
import unittest

import fitz

ROOT = Path(__file__).resolve().parents[2]
SOURCE = """#import "/content/book-style.typ": book-style
#import "/content/numbering.typ": section-number
#import "/content/statements.typ": (
  definition, exercise, exercises, lemma, ring-example,
)
#show: book-style
#set heading(numbering: section-number)
#set page(numbering: "1")
#page(numbering: none, header: none)[]
#counter(page).update(1)
= Chapter <ch:chapter>
== Section <sec:section>
{insertion}
#lemma[The target statement.] <lem:target>

#ring-example[The target example.] <exm:target>

{display}
$ a = b $ <eq:target>

Compare Lemma~@lem:target, Ring Example~@exm:target and @eq:target.

#exercises()
{exercise}
#exercise[The target exercise.] <ex:target>

See Exercise~@ex:target.
"""
INSERTIONS = (
    ('#definition[An earlier statement.] <def:earlier>\n\n'
     '#ring-example[An earlier example.] <exm:earlier>'),
    '$ c = d $ <eq:earlier>',
    '#exercise[An earlier exercise.] <ex:earlier>',
)


class StatementNumbering(unittest.TestCase):
    def compile(self, text):
        with tempfile.TemporaryDirectory(prefix='hartley-numbering-',
                                         dir='/tmp') as tmp:
            output = Path(tmp) / 'sample.pdf'
            result = subprocess.run([
                'typst', 'compile', '--root', str(ROOT),
                '--ignore-system-fonts', '--font-path',
                str(ROOT / 'assets/fonts'), '-', str(output),
            ], input=text, text=True, capture_output=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual(result.stderr, '')
            with fitz.open(output) as pdf:
                text = ' '.join(' '.join(page.get_text().split())
                                for page in pdf)
                links = [link for page in pdf for link in page.get_links()
                         if link['kind'] == fitz.LINK_GOTO]
                return text, links

    def test_insertion_renumbers_objects_and_references(self):
        for number, inserted in ((1, False), (2, True)):
            with self.subTest(inserted=inserted):
                statement, display, exercise = (
                    INSERTIONS if inserted else ('', '', ''))
                text, links = self.compile(SOURCE.format(
                    insertion=statement, display=display, exercise=exercise))
                self.assertIn(f'1.{number}. Lemma. The target statement',
                              text)
                self.assertIn(f'Ring Example {number}. The target example',
                              text)
                self.assertIn(f'Compare Lemma 1.{number}, Ring Example '
                              f'{number} and ({number}).', text)
                self.assertIn(f'{number}. The target exercise', text)
                self.assertIn(f'See Exercise {number}.', text)
                # Lemma, Ring Example, display and exercise references.
                self.assertGreaterEqual(len(links), 4)


if __name__ == '__main__':
    unittest.main()
