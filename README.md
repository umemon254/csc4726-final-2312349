# CSC 4726 Final Project: Mini Office Server
1 Introduction
- Name: Uzair Ahmed
- Registration number: 2312349
- Section: F
- N: 349

2 setup.sh
Two groups : sales349 and hr349 
4 users : Ali and Sara in sales, Omar and Zara in HR
/srv/backups, which only root can open

3 backup.sh
It compresses that team's folder into one .tar.gz file
Run it with: `sudo ./backup.sh sales349`

4 Nightly backup
runs at 2:30 am every night, once for each team

30 2 * * * /home/uzair/csc4726-final-2312349/backup.sh sales349
30 2 * * * /home/uzair/csc4726-final-2312349/backup.sh hr349



5 On a real office server
3-2-1 rule: 3 copies, on 2 types of storage, with 1 in another place
if the PC is off at 2:30 am, that backup is skipped, so a real server should stay on
