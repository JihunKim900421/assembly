# Claude Code Guidelines

## Project Overview
- x86-64 assembly practice project (Linux/WSL)
- Build: `gcc -nostdlib -no-pie [file].s -o [file]`
- Run: `./[file]` → check result with `echo $?`

## Work Guidelines
- Execute simple tasks immediately without exploration
- Skip reading files when content is obvious
- Respond concisely in Korean
- Use TodoWrite only for complex multi-step tasks

## File Search Optimization
- Read user-specified files directly instead of searching
- Avoid redundant Glob/Grep when file path is known
- For small projects, assume standard structure
- Minimize exploratory reads before editing
