# System Profile

| Component | Specification |
|---|---|
| CPU Model | 12th Gen Intel Core i3-1215U |
| CPU Cores | 6 cores, 8 threads (WSL shows 8 logical CPUs) |
| Total RAM | 8 GB installed (3.7 GiB allocated to WSL) |
| Available RAM | 3.3 GiB inside WSL at the time of checking |
| Primary Storage | 512 GB SSD (WD PC SN740) |
| Operating System | Ubuntu 26.04.1 LTS on WSL 2 (Windows host) |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

Commands used: `lscpu`, `free -h`, `lsblk`, `uname -a`. WSL is a virtual environment, so the physical core count, installed RAM and disk type were read from Windows.

## Binary Number Representation

### Decimal 75 to binary

- 75 ÷ 2 = 37 remainder 1
- 37 ÷ 2 = 18 remainder 1
- 18 ÷ 2 = 9 remainder 0
- 9 ÷ 2 = 4 remainder 1
- 4 ÷ 2 = 2 remainder 0
- 2 ÷ 2 = 1 remainder 0
- 1 ÷ 2 = 0 remainder 1

Reading the remainders from bottom to top: **75 = 1001011** in binary.

### Binary 110101 to decimal

| Digit | 1 | 1 | 0 | 1 | 0 | 1 |
|---|---|---|---|---|---|---|
| Weight | 2^5 = 32 | 2^4 = 16 | 2^3 = 8 | 2^2 = 4 | 2^1 = 2 | 2^0 = 1 |
| Value | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

### Why computers use binary

Computers use binary because their electronic circuits can reliably tell apart two states, on and off, which map directly to 1 and 0.
