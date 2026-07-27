# Linux Cheatsheet

A quick reference for common Linux commands useful in cloud-native environments.

## File Navigation

```bash
pwd                      # Print working directory
ls -la                   # List files with details
cd /path/to/dir          # Change directory
find / -name "*.yaml"    # Find files by name
find . -type f -mmin -5  # Files modified in last 5 minutes
```

## Text Processing

```bash
cat file.txt             # Display file
grep "pattern" file.txt  # Search in file
grep -r "pattern" .      # Recursive search
awk '{print $1}' file    # Print first column
sed 's/old/new/g' file   # Replace text
sort file.txt            # Sort lines
uniq file.txt            # Remove duplicates
wc -l file.txt           # Count lines
head -n 10 file.txt      # First 10 lines
tail -f file.txt         # Follow file changes
```

## Permissions

```bash
ls -la                   # View permissions
chmod 644 file.txt       # Set file permissions
chmod +x script.sh       # Make executable
chown user:group file    # Change ownership
stat file.txt            # Detailed file info
```

## Processes

```bash
ps aux                   # List all processes
top                      # Interactive process viewer
htop                     # Enhanced process viewer
kill -9 <pid>            # Force kill process
pkill <name>             # Kill by name
jobs                     # List background jobs
bg / fg                  # Background/foreground job
```

## Networking

```bash
ip addr                  # Network interfaces
ip route                 # Routing table
ss -tlnp                 # Listening TCP ports
ss -ulnp                 # Listening UDP ports
curl http://host:port    # HTTP request
curl -v https://host     # Verbose HTTP request
dig hostname             # DNS lookup
nslookup hostname        # DNS lookup
traceroute hostname      # Trace route
ping -c 4 hostname       # Ping
netstat -tlnp            # Network connections (legacy)
```

## Storage

```bash
df -h                    # Disk usage
du -sh /path             # Directory size
mount                    # Show mounted filesystems
lsblk                    # List block devices
fdisk -l                 # Disk partitions
```

## Users and Groups

```bash
whoami                   # Current user
id                       # User and group IDs
groups                   # User groups
useradd <username>       # Add user
usermod -aG group user   # Add user to group
passwd <username>        # Change password
su - <username>          # Switch user
sudo command             # Run as root
```

## systemd

```bash
systemctl status <service>   # Service status
systemctl start <service>    # Start service
systemctl stop <service>     # Stop service
systemctl enable <service>   # Enable on boot
systemctl disable <service>  # Disable on boot
systemctl restart <service>  # Restart service
journalctl -u <service>      # View service logs
journalctl -f                # Follow all logs
```
