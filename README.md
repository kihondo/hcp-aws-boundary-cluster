### Reload `systemd` and Start `boundary-worker` service
```
sudo systemctl daemon-reload
sudo systemctl enable boundary-worker.service
sudo systemctl start boundary-worker.service
sudo systemctl status boundary-worker.service
```

### Troubleshooting
* If the service fails to start:
```
# Check detailed error logs
sudo journalctl -u boundary-worker.service -l --no-pager

# Check service file syntax
sudo systemd-analyze verify /etc/systemd/system/boundary-worker.service
```

### Verify Worker Registration Successfully
```
sudo journalctl -u boundary-worker.service -l --no-pager
```
