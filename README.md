# nginxloganalyser

# Nginx Log Analyzer

🔍 Learn shell scripting by building a practical tool to analyze nginx access logs. Extract top IPs, paths, status codes, and user agents with shell commands.

**Project Reference:** [roadmap.sh - Nginx Log Analyzer](https://roadmap.sh/projects/nginx-log-analyser)

## 📋 About This Project

This is a hands-on learning project for shell scripting fundamentals. You'll master:
- **Text processing** with `awk`
- **Sorting and filtering** with `sort`, `uniq`, `grep`
- **Piping commands** together
- **Real-world problem solving** with log analysis

Perfect for DevOps beginners and anyone wanting to improve their shell scripting skills!

## ✨ Features

✅ Analyze nginx access logs instantly
✅ Top 5 IP addresses with most requests
✅ Top 5 most requested paths
✅ Top 5 response status codes
✅ Top 5 user agents
✅ Total request count
✅ Color-coded output
✅ Multiple solution approaches
✅ Production-ready error handling

## 📦 What's Included

### Scripts

| Script | Description | Use Case |
|--------|-------------|----------|
| `log-analyzer-simple.sh` | Clean, easy to understand | Learning |
| `log-analyzer-awk.sh` | Professional with colors | Production |
| `sample_nginx.log` | Test data (20 requests) | Testing |

### Documentation

| File | Purpose |
|------|---------|
| `NGINX_LOG_STEP_BY_STEP.md` | Complete tutorial (step 1-6) |
| `LOG_ANALYZER_TUTORIAL.md` | In-depth explanations |
| `LOG_ANALYZER_README.md` | Usage guide and reference |

## 🚀 Quick Start

### 1. Clone and Setup

```bash
git clone https://github.com/yourusername/nginx-log-analyzer.git
cd nginx-log-analyzer
chmod +x log-analyzer-*.sh
```

### 2. Test with Sample Log

```bash
./log-analyzer-simple.sh sample_nginx.log
```

### 3. Use with Real Logs

```bash
# Analyze production logs
sudo ./log-analyzer-simple.sh /var/log/nginx/access.log

# Or analyze your custom log
./log-analyzer-simple.sh /path/to/your/access.log
```

## 📊 Example Output

```
📊 Nginx Log Analysis Report
============================

Top 5 IP Addresses with Most Requests:
45.76.135.253 - 7 requests
142.93.143.8 - 5 requests
43.224.43.187 - 4 requests
178.128.94.113 - 4 requests

Top 5 Most Requested Paths:
/api/v1/users - 6 requests
/api/v1/products - 4 requests
/api/v1/payments - 4 requests
/api/v1/reviews - 3 requests
/api/v1/orders - 3 requests

Top 5 Response Status Codes:
200 - 13 requests
404 - 2 requests
201 - 2 requests
500 - 1 requests
401 - 1 requests

Top 5 User Agents:
Mozilla/5.0 - 7 requests
Chrome/96.0 - 5 requests
Safari/14.0 - 4 requests
Firefox/91.0 - 4 requests

============================
Total requests: 20
```

## 📚 Learning Path

### Step 1: Understanding the Log Format
Read `NGINX_LOG_STEP_BY_STEP.md` to understand:
- What each field in a log line represents
- How to extract fields with `awk`

```
45.76.135.253 - - [16/Aug/2024:10:06:48] "GET /api/v1/users HTTP/1.1" 200 1024 "-" "Mozilla/5.0"
^              ^   ^                      ^   ^                         ^   ^    ^   ^
IP             -   Date/Time              Method Path                  Status Size  UA
```

### Step 2: Learn the Pipeline
Understand how commands chain together:

```bash
awk         # Extract fields
  | sort    # Group data
  | uniq -c # Count occurrences
  | sort -rn # Sort by count (highest first)
  | head -5  # Get top 5
  | awk     # Format output
```

### Step 3: Complete Analysis

Run the script and understand each part:

```bash
# IP analysis
awk '{print $1}' access.log | sort | uniq -c | sort -rn | head -5 | awk '{printf "%s - %d requests\n", $2, $1}'

# Path analysis
awk -F'"' '{print $2}' access.log | awk '{print $2}' | sort | uniq -c | sort -rn | head -5 | awk '{printf "%s - %d requests\n", $2, $1}'

# Status codes
awk '{print $9}' access.log | sort | uniq -c | sort -rn | head -5 | awk '{printf "%s - %d requests\n", $2, $1}'

# User agents
awk -F'"' '{print $(NF-1)}' access.log | sort | uniq -c | sort -rn | head -5 | awk '{printf "%s - %d requests\n", $2, $1}'
```

### Step 4: Build Your Own
Modify the scripts to:
- Add more analyses
- Filter by date range
- Export to CSV
- Add error handling

## 🛠️ Requirements

- Linux/Unix/macOS
- Bash shell
- Standard utilities: `awk`, `sort`, `uniq`, `head`, `grep`, `sed`

All tools are pre-installed on modern systems!

## 📍 Finding Nginx Logs

### Common Locations

```bash
# Debian/Ubuntu
/var/log/nginx/access.log

# RHEL/CentOS
/var/log/nginx/access.log

# macOS
/usr/local/var/log/nginx/access.log

# Docker
/var/log/nginx/access.log
```

### Find Logs Automatically

```bash
# Search system for nginx logs
sudo find / -name "*access.log" -path "*/nginx/*" 2>/dev/null

# Check nginx configuration
sudo nginx -T | grep access_log

# View nginx process
ps aux | grep nginx
```

## 🎓 What You'll Learn

### Commands

| Command | Purpose |
|---------|---------|
| `awk` | Extract fields by position |
| `sort` | Arrange data in order |
| `uniq -c` | Count occurrences |
| `head -n` | Get first N lines |
| `grep` | Find patterns |
| `sed` | Text substitution |
| `\|` (pipe) | Chain commands |

### Concepts

✅ Text processing and filtering
✅ Data aggregation and counting
✅ Sorting and ranking
✅ Output formatting
✅ Command piping
✅ Error handling
✅ Shell scripting best practices

## 💻 Usage Examples

### Analyze production logs

```bash
sudo ./log-analyzer-simple.sh /var/log/nginx/access.log
```

### Monitor in real-time

```bash
# Watch for top IPs
watch -n 5 'awk "{print $1}" /var/log/nginx/access.log | sort | uniq -c | sort -rn | head -5'
```

### Export analysis

```bash
./log-analyzer-simple.sh /var/log/nginx/access.log > analysis.txt
```

### Analyze specific time range

```bash
# Logs from specific date
grep "16/Aug/2024" /var/log/nginx/access.log | ./log-analyzer-simple.sh /dev/stdin

# Logs from specific IP
grep "^45.76.135.253" /var/log/nginx/access.log | ./log-analyzer-simple.sh /dev/stdin
```

## 🧪 Testing

### Test with sample data

```bash
./log-analyzer-simple.sh sample_nginx.log
```

### Create your own test log

```bash
cat > test.log << 'EOF'
45.76.135.253 - - [16/Aug/2024:10:06:48 +0000] "GET /api/v1/users HTTP/1.1" 200 1024 "-" "Mozilla/5.0"
142.93.143.8 - - [16/Aug/2024:10:06:49 +0000] "GET /api/v1/products HTTP/1.1" 200 2048 "-" "Chrome/96.0"
45.76.135.253 - - [16/Aug/2024:10:06:50 +0000] "POST /api/v1/orders HTTP/1.1" 201 512 "-" "Mozilla/5.0"
EOF

./log-analyzer-simple.sh test.log
```

## 🚧 Stretch Goals

Extend the project by adding:

- ✅ Filter by status code (only 2xx, 4xx, etc.)
- ✅ Filter by date range
- ✅ Requests by HTTP method (GET, POST, etc.)
- ✅ Response time analysis
- ✅ Bandwidth analysis
- ✅ Export to CSV/JSON
- ✅ Visualize with charts
- ✅ Email reports
- ✅ Schedule with cron

Example - Requests by method:

```bash
grep -oE '"(GET|POST|PUT|DELETE)' /var/log/nginx/access.log | sort | uniq -c | sort -rn
```

## 📖 Documentation

Each file contains detailed explanations:

1. **NGINX_LOG_STEP_BY_STEP.md**
   - Step 1: Extract fields
   - Step 2: Sort data
   - Step 3: Count occurrences
   - Step 4: Sort by count
   - Step 5: Get top 5
   - Step 6: Format output

2. **LOG_ANALYZER_TUTORIAL.md**
   - In-depth command explanations
   - Multiple solutions
   - Practice exercises

3. **LOG_ANALYZER_README.md**
   - Usage guide
   - Command reference
   - Troubleshooting

## ⚠️ Troubleshooting

### Permission Denied

```bash
chmod +x log-analyzer-*.sh
```

### File Not Found

```bash
# Check if log exists
ls -l /var/log/nginx/access.log

# Find log file
sudo find / -name "access.log" 2>/dev/null
```

### Permission Error on Log File

```bash
# Run with sudo
sudo ./log-analyzer-simple.sh /var/log/nginx/access.log

# Or change permissions
sudo chmod +r /var/log/nginx/access.log
```

### Incorrect Output

```bash
# Check log format
head -1 /var/log/nginx/access.log

# Should show format like:
# IP - - [DATE:TIME] "METHOD PATH HTTP/VERSION" STATUS SIZE "-" "USER_AGENT"
```

## 📝 Log File Format

Standard nginx access log format:

```
IP - - [DATE:TIME] "METHOD PATH HTTP/VERSION" STATUS SIZE "-" "USER_AGENT"
```

Example:
```
45.76.135.253 - - [16/Aug/2024:10:06:48 +0000] "GET /api/v1/users HTTP/1.1" 200 1024 "-" "Mozilla/5.0"
```

Fields:
- **IP**: Client IP address (field 1)
- **-**: Reserved (fields 2-3)
- **DATE:TIME**: Request timestamp (field 4)
- **METHOD**: HTTP method GET/POST/etc (in field 5)
- **PATH**: Request path (field 6)
- **HTTP/VERSION**: Protocol version (field 7)
- **STATUS**: Response code 200/404/etc (field 9)
- **SIZE**: Response size in bytes (field 10)
- **REFERRER**: Referrer URL (field 11)
- **USER-AGENT**: Browser/client info (field 12)

## 🤝 Contributing

Improvements welcome! You can:

- ✅ Add new analyses
- ✅ Improve documentation
- ✅ Add edge case handling
- ✅ Create alternative solutions
- ✅ Add tests
- ✅ Optimize performance

## 📚 Resources

- [roadmap.sh - Nginx Log Analyzer Project](https://roadmap.sh/projects/nginx-log-analyser)
- [AWK Tutorial](https://www.gnu.org/software/gawk/manual/)
- [Bash Scripting Guide](https://www.gnu.org/software/bash/manual/)
- [Linux Command Line](https://linuxcommand.org/)

## 📄 License

MIT License - Feel free to use and modify for learning

## 🎯 Next Steps After Completing This

1. **Advanced Shell Scripting**
   - Functions and loops
   - Error handling
   - Advanced data structures

2. **Real-World Projects**
   - Log aggregation
   - Monitoring systems
   - Backup automation

3. **DevOps Skills**
   - Cloud logging (CloudWatch, Stackdriver)
   - Log analysis tools (ELK Stack, Splunk)
   - Container logging (Docker, Kubernetes)

---

## 📊 Project Roadmap

- [x] Basic log analysis
- [x] Multiple solutions (awk, grep)
- [x] Step-by-step tutorial
- [x] Sample test data
- [ ] Advanced filtering
- [ ] CSV/JSON export
- [ ] Visualization
- [ ] Web UI dashboard
- [ ] Real-time streaming
- [ ] Cloud integration

---

**Happy Learning! Master shell scripting one log at a time.** 🚀

Questions? Open an issue or check the documentation files!
