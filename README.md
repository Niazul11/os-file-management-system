# File Management System

[![CI](https://github.com/Niazul11/os-file-management-system/actions/workflows/ci.yml/badge.svg)](https://github.com/Niazul11/os-file-management-system/actions/workflows/ci.yml)

**A menu-driven file manager for the terminal, written in Bash**

An operating systems course project. It covers everyday file work, such as browsing, creating, copying, moving, searching and deleting, through a numbered menu, so no command has to be memorised.

```text
╔═══════════════════════════════════════════════════════════════════════╗
║                        FILE MANAGEMENT SYSTEM                         ║
╚═══════════════════════════════════════════════════════════════════════╝

 Location : /home/user/projects
 Time     : 2026-12-26 20:15:00
─────────────────────────────────────────────────────────────────────────
 1. Navigate         6. Edit File
 2. List Files       7. Search File
 3. Create File      8. View Content
 4. Delete File/Dir  9. Copy File
 5. Rename/Move      0. Exit
─────────────────────────────────────────────────────────────────────────
 Enter Choice:
```

## Features

| Option | What it does |
|---|---|
| Navigate | Open a folder by number, name or path, or go back with `..` |
| List files | Show up to 20 folders and 20 files of any directory |
| Create file | Make an empty `.c`, `.sh` or `.txt` file |
| Delete | Remove a file or a whole folder after a `y/n` question |
| Rename or move | Type a new name to rename, or a path to move |
| Edit | Open a file in `nano` |
| Search | Find a file by name in the current folder or the whole system |
| View content | Print a text file; binary files are refused |
| Copy | Copy a file, asking before it replaces another one |

If a name is not in the current folder, the program looks for it in the subfolders and uses the first match. The delete option shows the path it found before it asks, so read it before you answer. Deleted files do not go to a recycle bin.

## Run

You need Bash 4 or later with the usual `find`, `file` and `nano` commands. It works on Linux and in Git Bash on Windows.

```bash
git clone https://github.com/Niazul11/os-file-management-system.git
cd os-file-management-system
chmod +x file_manager.sh
./file_manager.sh
```

## Author

**Md. Niazul Islam Naim** · [Portfolio](https://niazulnaimportfolio.vercel.app) · [GitHub](https://github.com/Niazul11)

## License

[MIT](LICENSE)
