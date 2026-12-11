# Pandemonium 3DS prototype

A starter Nintendo 3DS Homebrew project using devkitARM and libctru.

## Important
- This is an original, text-based prototype, not the commercial game's source code or extracted assets.
- Gameplay uses fictional magic-load values and imaginary potions; it is not a real-world drinking simulator.
- This is an early scaffold. Exact official level values, full event logic, character art, animations, and endings are not implemented.
- The GitHub Actions workflow builds a `.3dsx` from the project ZIP uploaded to the repository root as `pandemonium_3ds_prototype.zip`.

## Build on GitHub using an iPhone
1. Create a new GitHub repository.
2. Upload this ZIP file to the repository root with the exact name `pandemonium_3ds_prototype.zip`.
3. Create `.github/workflows/build.yml` in the repository and paste the workflow file supplied in this project.
4. Open the repository's Actions tab and run **Build Nintendo 3DS homebrew**.
5. When it finishes successfully, open the run and download the `pandemonium3ds-3dsx` artifact.

## Local build
With devkitPro/devkitARM installed, extract this project folder and run `make`.

## Controls
- Title: A to start
- Battle: Left/Right select cup, A choose, B open cards, X reveal (debug)
- Cards: Left/Right select, A use, B back
- Start: return to title
