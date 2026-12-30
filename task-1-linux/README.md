
# Task 1 - Linux Administration and Shell Scripting

## 1. Objective

Automate disk usage analysis, log file identification, backup,
and compression using a Bash shell script.

The script identifies log files larger than 50 MiB and older
than 7 days, creates backups, compresses eligible files, and
generates execution reports.

## 2. Environment

- Operating System: Ubuntu 26.04.1 LTS (WSL2)
- Shell: Bash
- Editor: Visual Studio Code
- Compression Tool: Gzip
- Backup Method: File Copy
- Version Control: Git

## 3. Directory Structure

    devops-assessment/
    ├── task-1-linux/
    │   ├── log_cleanup.sh
    │   └── README.md
    └── evidence/
        └── linux/
            ├── 01_disk_analysis.png
            ├── 01b_directory_usage.png
            ├── 02_log_filtering.png
            ├── 02b_top5_and_syntax.png
            ├── 03_cleanup_success.png
            ├── 04_backup_verification.png
            ├── 05_repeat_execution.png
            ├── 06_error_handling.png
            └── Execution reports (.txt)

Working directories:

- Logs: ~/devops-lab/logs
- Backups: ~/devops-lab/backups
- Reports: ~/devops-assessment/evidence/linux

## 4. Features

- Displays disk usage before and after cleanup.
- Identifies the top 5 largest files.
- Identifies log files larger than 50 MiB.
- Identifies log files older than 7 days.
- Backs up and compresses logs meeting both conditions.
- Creates unique backup directories for each execution.
- Generates timestamped execution reports.
- Handles filenames containing spaces.
- Excludes symbolic links from file selection.
- Validates the target directory before processing.
- Reports successful and failed operations.
- Supports repeated execution without reprocessing
  compressed files.
- Returns a non-zero exit code for detected failures.

## 5. Sample Data Setup

The following commands reproduce the test environment.
Run them only in a fresh test environment.

    mkdir -p ~/devops-lab/logs
    mkdir -p ~/devops-lab/backups
    cd ~/devops-lab/logs

Create sample log files:

    fallocate -l 1M application.log
    fallocate -l 5M access.log
    fallocate -l 10M error.log
    fallocate -l 20M old_application.log
    fallocate -l 15M old_error.log
    fallocate -l 60M large.log
    fallocate -l 75M old_large.log
    fallocate -l 55M "old server.log"

Set modification timestamps:

    touch -d "10 days ago" old_application.log
    touch -d "15 days ago" old_error.log
    touch -d "12 days ago" old_large.log
    touch -d "10 days ago" "old server.log"

Create a symbolic link:

    ln -s old_large.log linked.log

Verify sample files:

    ls -lh

## 6. Linux Administration Commands

Check filesystem disk usage:

    df -h

Check log directory usage:

    du -sh ~/devops-lab/logs

List files by disk usage:

    du -ah ~/devops-lab/logs | sort -rh

Identify the top 5 largest files:

    find ~/devops-lab/logs -type f -printf '%s\t%p\n' \
        | sort -nr | head -n 5 | numfmt --field=1 --to=iec

Identify log files larger than 50 MiB:

    find ~/devops-lab/logs -type f -name "*.log" -size +50M

Identify log files older than 7 days:

    find ~/devops-lab/logs -type f -name "*.log" -mmin +10080

Identify files meeting both cleanup conditions:

    find ~/devops-lab/logs -type f -name "*.log" \
        -size +50M -mmin +10080

## 7. Script Execution

Navigate to the project directory:

    cd ~/devops-assessment/task-1-linux

Make the script executable:

    chmod +x log_cleanup.sh

Validate Bash syntax:

    bash -n log_cleanup.sh

Execute the script:

    ./log_cleanup.sh

The script performs disk analysis, file identification,
backup, compression, and execution reporting.

## 8. Script Workflow

1. Initialize configuration and directory paths.
2. Validate the target directory.
3. Restrict operations to the designated test directory.
4. Create backup and report directories.
5. Display disk usage before cleanup.
6. Identify the top 5 largest files.
7. Identify large and old log files.
8. Select files meeting both cleanup conditions.
9. Create backups of eligible files.
10. Compress eligible log files using gzip.
11. Display disk usage after cleanup.
12. Generate the final execution summary.
13. Return the appropriate exit code.

## 9. Backup and Compression Verification

List compressed files:

    ls -lh ~/devops-lab/logs

List backup files:

    ls -lhR ~/devops-lab/backups

Verify gzip archive integrity:

    gzip -tv ~/devops-lab/logs/*.gz

The decompressed contents of both processed files were
compared against their original backup copies using cmp.

Both backup comparisons passed successfully.

## 10. Error Handling

Test a nonexistent directory:

    ./log_cleanup.sh "$HOME/devops-lab/nonexistent"
    echo "Exit code: $?"

Observed output:

    ERROR: Target directory does not exist.
    Exit code: 1

Test an unauthorized directory:

    ./log_cleanup.sh /tmp
    echo "Exit code: $?"

Observed output:

    ERROR: Only the test logs directory is allowed.
    Exit code: 1

Both error handling tests passed.

## 11. Test Results

| Test Case | Result |
|---|---|
| Bash syntax validation | PASS |
| Disk usage analysis | PASS |
| Top 5 largest files identification | PASS |
| File size filtering | PASS |
| File age filtering | PASS |
| Combined size and age filtering | PASS |
| Backup creation | PASS |
| Gzip compression | PASS |
| Gzip archive integrity | PASS |
| Backup content verification | PASS |
| Filename containing spaces | PASS |
| Symbolic link exclusion from selection | PASS |
| Repeat execution | PASS |
| Nonexistent directory handling | PASS |
| Unauthorized directory handling | PASS |

## 12. Execution Summary

| Metric | Result |
|---|---|
| Initial log directory usage | Approximately 241 MiB |
| Final log directory usage | Approximately 112 MiB |
| Log directory space reduction | Approximately 129 MiB |
| Files processed | 2 |
| Failed operations | 0 |
| Backup integrity | PASS |
| Repeat execution files processed | 0 |
| Invalid directory exit code | 1 |
| Unauthorized directory exit code | 1 |

Successfully processed files:

- old_large.log (75 MiB)
- old server.log (55 MiB)

Compressed output files:

- old_large.log.gz
- old server.log.gz

Original files are retained in the backup directory.

The reported space reduction applies only to the log
directory. It does not represent total filesystem space
savings because original backup copies are retained.

## 13. Safety Measures

- Uses Bash strict mode with set -euo pipefail.
- Validates target directory existence.
- Restricts operations to the designated test directory.
- Selects regular log files using find with -type f.
- Creates backups before compression.
- Generates unique backup directories.
- Records execution results in timestamped reports.
- Returns a non-zero exit code for detected failures.

## 14. Symbolic Link Handling

The script uses find with -type f and does not follow
symbolic links during file selection.

The symbolic link linked.log was not directly processed.

However, a symbolic link may become dangling when its
target file is compressed and the original path is removed.

This behavior was observed during testing and is a known
limitation of the current implementation.

## 15. Actively Written Logs

The script is designed for a controlled test environment
using inactive sample log files.

It does not detect files that are actively being written
by running applications.

For production environments, logrotate or application-
supported log rotation should be used to safely manage
active log files.

Additional file locking, active file detection, backup
retention policies, and concurrency controls would be
required for production use.

## 16. Evidence

All screenshots and execution reports are stored in:

    ~/devops-assessment/evidence/linux

Evidence screenshots:

| File | Description |
|---|---|
| 01_disk_analysis.png | Filesystem disk usage |
| 01b_directory_usage.png | Log directory usage |
| 02_log_filtering.png | Size and age filtering |
| 02b_top5_and_syntax.png | Largest files and syntax validation |
| 03_cleanup_success.png | Successful cleanup execution |
| 04_backup_verification.png | Backup and gzip integrity |
| 05_repeat_execution.png | Repeat execution verification |
| 06_error_handling.png | Invalid directory testing |

Execution reports contain disk usage details, processing
results, backup locations, and execution summaries.

## 17. Conclusion

The Bash script successfully automated the tested Linux
log maintenance operations, including disk usage analysis,
file identification, backup, compression, and reporting.

Both eligible log files were successfully processed with
zero reported failed operations.

Backup integrity, repeat execution, and directory
validation were successfully verified.

The implementation demonstrates Linux administration,
Bash scripting, filesystem management, troubleshooting,
and automation skills in a controlled test environment.
