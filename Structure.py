from pathlib import Path

# 1. Dónde se crea
route = Path(".")

# 2. Estructura
structure = {
	"InformationGathering": [],
	"Reconnaissance": [],
	"Exploits": [],
	"Users": ["Credentials.txt"],
	"Evidence": []
}

for folder, files in structure.items():
	folder_route = route / folder

	folder_route.mkdir(parents=True, exist_ok=True)
	print(f"[DIR] {folder_route}")

	for file in files:
		file_route = folder_route / file

		file_route.touch(exist_ok=True)
		print(f" [FILE] {file_route}")
