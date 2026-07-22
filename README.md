# :lock: CIS Debian 11/12/13 Hardening


<p align="center">
      <img src="https://repository-images.githubusercontent.com/56690366/bbe7c380-55b2-11eb-84ba-d06bf153fe8b" width="300px">
</p>

![Shell-linter](https://github.com/ovh/debian-cis/workflows/Run%20shell-linter/badge.svg)
![Functionnal tests](https://github.com/ovh/debian-cis/workflows/Run%20functionnal%20tests/badge.svg)
![Release](https://github.com/ovh/debian-cis/workflows/Create%20Release/badge.svg)

![Realease](https://img.shields.io/github/v/release/ovh/debian-cis)
![License](https://img.shields.io/github/license/ovh/debian-cis)
---


```console
$ bin/hardening.sh --audit-all
[...]
hardening [INFO] Treating /opt/cis-hardening/bin/hardening/6.2.19_check_duplicate_groupname.sh
6.2.19_check_duplicate_gr [INFO] Working on 6.2.19_check_duplicate_groupname
6.2.19_check_duplicate_gr [INFO] Checking Configuration
6.2.19_check_duplicate_gr [INFO] Performing audit
6.2.19_check_duplicate_gr [ OK ] No duplicate GIDs
6.2.19_check_duplicate_gr [ OK ] Check Passed
[...]
################### SUMMARY ###################
      Total Available Checks : 232
         Total Runned Checks : 166
         Total Passed Checks : [ 142/166 ]
         Total Failed Checks : [  24/166 ]
   Enabled Checks Percentage : 71.00 %
       Conformity Percentage : 85.00 %
```

## :rocket: Tổng hợp script
Các file tổng hợp script dựa theo tài liệu Hardening Proxmox có thể xem trong file ./bin/CIS-LEVEL

## :dizzy: Quickstart

Step 1: 
```console
git clone https://github.com/dungphung411/debian-cis.git && cd debian-cis
```
Step 2
```console
chmod +x pre-run.sh
chmod +x etc/conf.d/change.sh
./pre-run.sh
./bin/hardening.sh --audit-all
```
Step 3
```console
./etc/conf.d/change.sh
./bin/hardening.sh --set-hardening-level 2
./bin/hardening.sh --apply 
./bin/hardening.sh --apply
```
Step 4
```console
Khi chạy xong là đã gần hoàn thành rồi. Có thể xem logs xem còn phần nào chưa harden và xử lí nốt
```