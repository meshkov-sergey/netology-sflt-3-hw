#!/bin/bash

# Сама команда резервного копирования
rsync -a --delete -c --exclude ".*" /home/sergey/ /tmp/backup

# Проверяем, как она завершилась
if [ $? -eq 0 ]; then
    # Если код возврата 0 (успех)
    logger "[BACKUP SUCCESS] Mirror backup of /home/sergey to /tmp/backup completed successfully."
else
    # Если код возврата не 0 (ошибка)
    logger "[BACKUP FAILED] Mirror backup of /home/sergey to /tmp/backup failed. Check rsync output."
fi
