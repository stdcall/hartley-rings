"""Install the GAP packages that the Sage checks need beyond those of a
standard SageMath into the user GAP root (~/.gap/pkg): AutPGrp, automorphism
groups of p-groups (checks/sage/ch01-915.py, ch01b.py, ch07-08.py). The
SageMath container of CI may lack it; a local SageMath installation with the
optional GAP packages has it already. Pinned version, verified by SHA-256;
nothing else is changed.

usage: sage -python scripts/install_gap_packages.py
"""
import hashlib
import io
from pathlib import Path
import tarfile
import urllib.request

PACKAGES = (
    ('https://github.com/gap-packages/autpgrp/releases/download/v1.11/'
     'autpgrp-1.11.tar.gz',
     'ade6c143b5b9b03c5c4c5b121732287146aa79d40de53d5383383c76f8cc1eb2'),
)

target = Path.home() / '.gap' / 'pkg'
target.mkdir(parents=True, exist_ok=True)
for url, digest in PACKAGES:
    with urllib.request.urlopen(url, timeout=300) as response:
        data = response.read()
    actual = hashlib.sha256(data).hexdigest()
    if actual != digest:
        raise SystemExit(f'{url}: SHA-256 {actual}, expected {digest}')
    with tarfile.open(fileobj=io.BytesIO(data), mode='r:*') as archive:
        archive.extractall(target, filter='data')
    print('installed', url.rsplit('/', 1)[1], 'in', target)
