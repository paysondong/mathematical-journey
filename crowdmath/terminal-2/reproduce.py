"""Run the numerical checks in a clean temporary directory, compare JSON, and exit."""
import json
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
from pathlib import Path

def main():
    if not __debug__ or sys.version_info < (3,10):
        raise RuntimeError("Use Python 3.10 or later with assertions on.")
    here=Path(__file__).resolve().parent
    tasks=[('branches','branches.py'),('wide','wide.py'),
           ('independent','crosscheck.py','--wide'),('geometry','geometry.py'),
           ('checks','checks.py')]
    with TemporaryDirectory() as directory:
        work=Path(directory)
        out=work/'output'
        out.mkdir()
        for src in ['sieve.py']+[task[1] for task in tasks]:
            shutil.copyfile(here/src,work/src)
        for name,*args in tasks:
            data=subprocess.check_output([sys.executable,'-B',*args],cwd=work)
            expected=(here/'output'/(name+'.json')).read_bytes()
            if json.loads(data)!=json.loads(expected):
                raise RuntimeError('JSON differs from the reference for '+name)
            (out/(name+'.json')).write_bytes(data)
            print('PASS',name,flush=True)
        print('All five JSON files match. These tests do not certify the infinite statements.')

if __name__=='__main__':
    main()
