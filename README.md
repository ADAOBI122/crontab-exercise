# Memory Logging and Email Cron Exercise

## Objective

The goal of this exercise was to:

1. Create a **bash script** that runs every hour to log the system’s **RAM usage** to a file.  
2. Send the content of that file as an **email at midnight**.  
3. Ensure the log file starts fresh for the new day.  
4. Submit the **script, cronjob, and a sample email**.

---

## Steps Taken

### 1. Setting up the environment

- Installed the necessary package to send emails:

```bash
sudo apt update
sudo apt install mailutils -y

##2. Creating the bash script

Created a script called cron.sh in the working directory (~/crondir):
Made it executable:
chmod +x cron.sh 

##Notes on the script:

$MEMORY_FILE is a variable holding the log filename, which allows flexibility.

>> ensures logs are appended, not overwritten.

Using vagrant as the email recipient allows local testing without Gmail SMTP.


##3.Testing the script

Ran the script manually:

./cron.sh

Checked that memory-file contains date and RAM usage.

#Verified email locally:

mail

Result: email was received locally with memory usage log.

##4. Setting up the cron job

Edited the user crontab:

crontab -e

Added these lines:

# Log memory every hour at minute 0
0 * * * * /home/vagrant/crondir/cron.sh

# Send email at midnight and reset log
0 0 * * * /home/vagrant/crondir/cron.sh

Explanation:

0 * * * * → runs script every hour at minute 0.

0 0 * * * → runs script at midnight to send email.

The same script handles both logging and sending email.

##5. Reading email

Used the mail command:

mail

Selected the new message to see:

Subject: Memory Usage Report
From: vagrant@ubuntu-jammy
To: vagrant

![Local email screenshot]main_vagrant_mail_message.jpg

Confirms that the script successfully logs memory and sends it via email locally.

##6. Notes on Gmail SMTP

Attempting to send email to an external Gmail account failed because Gmail requires App Passwords for SMTP.

Local delivery to vagrant is fully functional and satisfies the exercise requirements.

##7. Folder structure for submission
crondir/
├── cron.sh        # bash script
├── memory-file    # sample log file
├── README.md      # this explanation
##8. Summary

Created a bash script to log memory usage hourly.

Configured a cron job to run it every hour and send a report at midnight.

Verified local email delivery.

Used a log file (memory-file) to accumulate all hourly logs, which is then sent via email.

The script and cron setup are flexible, clear, and fully automated for daily memory logging.
