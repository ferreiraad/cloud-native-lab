# Linux Labs

Hands-on exercises for Linux administration skills relevant to cloud-native environments.

## Learning Roadmap

| Area                        | Topics                                          |
|-----------------------------|-------------------------------------------------|
| [shell/](shell/)            | Shell navigation, scripting, text processing    |
| [files-and-permissions/](files-and-permissions/) | Filesystem, permissions, ownership |
| [processes/](processes/)    | Processes, signals, job control                 |
| [systemd/](systemd/)        | Services, units, journal                        |
| [networking/](networking/)  | IP, DNS, ports, HTTP, troubleshooting           |
| [storage/](storage/)        | Filesystems, mounts, LVM, disk tools            |
| [users-and-groups/](users-and-groups/) | User management, sudo, PAM          |
| [package-management/](package-management/) | apt, yum, dnf, snap               |
| [security/](security/)      | AppArmor, SELinux, capabilities, firewall       |
| [troubleshooting/](troubleshooting/) | Debugging techniques and tools       |

## Why Linux for Cloud-Native?

Kubernetes runs on Linux. Understanding the OS foundation helps with:

- Debugging container and node issues
- Understanding namespaces and cgroups (the foundation of containers)
- Configuring networking, storage and security
- Reading and writing effective shell scripts
- Understanding systemd services in nodes

## Topics

### Shell Navigation

```bash
pwd, ls, cd, find, grep, awk, sed, cut, tr, sort, uniq, wc
cat, head, tail, less, more
cp, mv, rm, mkdir, touch, ln
```

### Text Processing

```bash
grep -r "pattern" .
awk '{print $1, $3}' file.txt
sed 's/old/new/g' file.txt
cut -d: -f1 /etc/passwd
sort -k2 -n file.txt | uniq -c
```

### Permissions

```bash
ls -la
chmod 755 script.sh
chmod +x script.sh
chown user:group file
umask 022
```

### Processes

```bash
ps aux
top / htop
kill -9 PID
pkill process-name
pgrep process-name
```

### Services (systemd)

```bash
systemctl status nginx
systemctl start/stop/restart nginx
systemctl enable/disable nginx
journalctl -u nginx -f
journalctl --since "1 hour ago"
```

### Networking

```bash
ip addr show
ip route show
ss -tlnp
netstat -tlnp
curl -v http://host
dig hostname
nslookup hostname
traceroute hostname
```

### Storage

```bash
df -h
du -sh /path
lsblk
fdisk -l
mount /dev/sdb1 /mnt/data
```

### Users and Groups

```bash
useradd -m username
usermod -aG sudo username
passwd username
groups username
id username
```

### Troubleshooting

```bash
dmesg | tail
journalctl -xe
strace -p PID
lsof -p PID
tcpdump -i eth0 port 80
```
