# PRD Management Guide

## Folder Structure
- `PRD/versions/`: immutable PRD versions
- `PRD/CURRENT.md`: pointer to latest version
- `PRD/CHANGELOG.md`: version history

## Versioning Rules
1. Never overwrite existing files in `PRD/versions/`.
2. For any PRD change, create a new file named `PRD_vX.Y.Z.md`.
3. Update `PRD/CURRENT.md` to the new version.
4. Append a new entry in `PRD/CHANGELOG.md` with date and changes.
5. Keep root `PRD.md` synchronized to the latest version file for day-to-day development reference.
6. If implementation request conflicts with PRD, pause implementation and request explicit PRD change approval first.

## Current Version
- `v0.2.1`
