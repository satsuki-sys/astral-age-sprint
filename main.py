import os
import shutil
from pathlib import Path

here = Path(__file__).resolve().parent
output_folder = Path(os.environ.get("MAKEFUN_OUTPUT_DIR", "/output"))
destination = output_folder / "entry.png"
shutil.copyfile(here / "keyframes.jpg", destination)
print(destination)
