# Docker Prune Cron Job

## Usage

To set up a cron job that runs the Docker prune script daily at 4:00 AM:

1. Open crontab for editing:
   ```bash
   crontab -e
   ```

2. Add the following line to schedule the job:
   ```
   0 4 * * * /path/to/prune_docker.sh
   ```

3. Save and exit the editor.

## Cron Expression Details

The cron expression `0 4 * * *` means:
- `0` - at minute 0
- `4` - at hour 4 (4:00 AM)
- `*` - every day of the month
- `*` - every month
- `*` - every day of the week

## Notes

Make sure to replace `/path/to/prune_docker.sh` with the actual path where your script is located.

The cron job will automatically run the Docker image pruning command every day at 4:00 AM.