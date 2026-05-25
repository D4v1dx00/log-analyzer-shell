# Log Analyzer

A basic Bash CLI script for analyzing log files and identifying suspicious entries. This project was created to practice shell scripting, file validation, text processing with `grep`, and simple security-oriented log analysis.

## Features

- accept a log file as an argument
- validate whether the file was provided
- validate whether the file exists and is a regular file
- count:
    - total number of lines
    - failed entries
    - error entries
    - warning entries
    - SSH entries
- optionally print suspicious log entries
- optionally generate a text report file

## Requirements

- Bash
- `grep`
- `wc`

## How to run

```bash
chmod +x log_analyzer.sh
./log_analyzer.sh logs.txt
```