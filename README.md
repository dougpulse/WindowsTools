WindowsTools
============

### Some handy tools for use in Microsoft Windows
Copy to a folder in Windows.  The best way to do this is...
```
c:
cd %userprofile%\documents
git clone https://github.com/dougpulse/WindowsTools.git WindowsTools
```

Tested on Windows 7 and 10 in specific environments.  
Use at your own risk.  

In Windows 10, the default location of the SendTo folder is here:  
C:\Users\<username>\AppData\Roaming\Microsoft\Windows\SendTo  
%appdata%\Microsoft\Windows\SendTo  

#### Send To.js
- Install:  Double-click this to add it to the Send To list.  (Running this script with no arguments causes it to install itself.)
- Usage (preferred):  Select one or more files or folders, right-click | Send To | Send To to put them on the Send To list.
- Usage (alternate):  Drag one or more files or folders onto this to add them to the Send To list.

#### UNC Path.js

Produces the UNC path to the selected folder or file.  This is useful when communicating file locations with users who may have resources mapped to different drive letters than you do.
- Install:  Right-click | Send To | Send To (see above)
- Usage (preferred):  Select the files or folders you want the paths of, right-click | Send To | UNC Path, paste into text editor.
- Usage (alternate):  Drag one or more files or folders onto this, paste into text editor.

#### CommandLineHere

##### CommandLineHere.bat

Opens a Windows command line (cmd.exe) at the selected folder.
- Install:  Right-click | Send To | Send To (see above)
- Usage (preferred):  Select the folder you want to start at in the command line, right-click | Send To | CommandLineHere.
- Usage (alternate):  Drag a folder onto this.

##### CommandLineHereAdmin.bat
Same as CommandLineHere, but requests privilege elevation.

#### LyncKillCTRLEnter.reg

In Microsoft Outlook, CTRL+Enter is used to send the message.  In a Lync (Skype for Business) message window, this begins a "phone call" to the user(s) you're chatting with.  Since I use Outlook a lot, I find I'm constantly "ringing" peoples' "phones" via Skype for Business.  I find it very frustrating.  
To disable this behavior, just run this reg file.

#### DirSimple.js
Lists the directory structure of the folder.  Outputs one entry per line.  Each entry includes the full path to the object.
- Install:  Right-click | Send To | Send To (see above)
- Usage (preferred):  Select the files or folders you want the paths of, right-click | Send To | UNC Path, paste into text editor or spreadsheet.
- Usage (alternate):  Drag a folder onto this, paste into text editor or spreadsheet.

#### DirDetail.js
Lists the directory structure of the folder.  Outputs one entry per line.  Each line shows the path to the file, the file name, file size, date created, and date modified.
- Install:  Right-click | Send To | Send To (see above)
- Usage (preferred):  Select the files or folders you want the paths of, right-click | Send To | UNC Path, paste into text editor or spreadsheet.
- Usage (alternate):  Drag a folder onto this, paste into text editor or spreadsheet.

#### ShortKeys
Windows allows hotkeys.  For example, I use CTRL+ALT+X to open Excel.  This is done in the property of the shortcut.  I like to keep my hotkeys all in one place.
- Add a folder named hortkeys to `C:\Users\<username>\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\`
- Add to that folder any shortcuts to which you want to assign hotkey combinations.
- For each shortcut, open *Properties*, go to the *Shortcut* tab and add the *Shortcut key:* combination you want to use.

#### NewFile
Based on FileTypes (see below), this creates a registry entry to enable you to set default contents for a new file of the given type when using the "New" item on the context-sensitive toolbar in Windows Explorer.  
This requires input which is a file path to a file named `seed.<extension>`.  (like seed.htm or seed.bat)  
It does nothing if the "new file" capability for the given extension already exists.  
`newfile.ps1` is called by `newfile.bat`, which is called from the shortcut `newfile` (.lnk) which is configured to "Run as administrator" (which is required because we're writing to the registry).  
- Install:
  - Adjust the *Target* and *Start in* properties of the "newfile" shortcut
  - Right-click on the shortcut named "newfile" | Send To | Send To
- Usage:  Right-click on the seed file | Send To | newfile | Yes (on the UAC challenge)

#### WriteToDBTable
Writes the contents of a CSV file to a SQL Server database on the local machine.  
It does nothing if the file is not a CSV.  
`WriteToDBTable.ps1` is called by `WriteToDBTable.bat`.
- Warnings:
  - Uses the *dbatools* PowerShell module.  Documentation regarding the workhorse behind this script: https://docs.dbatools.io/#Import-DbaCsv
  - Assumes SQL Server is running and available on the local machine.
  - Only CSV files are allowed in this version.
  - Regarding the table:
    - If the table exists, records will be appended.
      - Running this script on the same file twice will result in duplicate rows.  That causes problems for some actions.
    - If the table exists but has a different structure, there may be unexpected results.
    - If the table doesn't exist, one will be created using VARCHAR(MAX) as the data type for every column.
    - Creating a table with appropriate column names and data types and an auto-increment column is preferred.
- Install:
  - Open WriteToDBTable.ps1 and adjust as needed.
  - Right-click on WriteToDBTable.bat | Send To | Send To
- Usage:  Right-click on the data file (CSV) | Send To | WriteToDBTable


#### NotepadRun
Run code from Notepad++.  If we assume this program is stored at %USERPROFILE%\repo\WindowsTools:

    %USERPROFILE%\repo\WindowsTools\NotepadRun.bat "$(FULL_CURRENT_PATH)"

Notepad++ runs the current SAVED version of the file.  So, to run what you see on the screen, use CTRL+S then F5.

#### Excel2CTE

Creates a common table expression with hard-coded values based on a selection copied from Excel.
- Install:  Right-click | Send To | Send To
  - Because this is PowerShell, the properties of the resulting shortcut in `%appdata%\Microsoft\Windows\SendTo` may need to be massaged like in the hotkey option, below.
- Usage:  
  - Select a continuous region in Excel.  For the current version, this must be one column wide.
  - Right-click | Send To | Excel2CTE
  - Paste the results somewhere.

Another option I like to use is to create a shortcut to this and assign a hot key.  For this example, I used A as the hotkey.
- Install: 
  - Create a shortcut (to anything)
    - I put these in `%appdata%\Microsoft\Windows\Start Menu\Programs\ShortKeys`
  - Edit the shortcut.
    - On the Shortcut tab:
      - Right-click | Properties
      - Start in:  {the folder where this repo live}
      - Target:  "C:\Program Files (x86)\PowerShell\7\pwsh.exe" .\Excel2CTE.ps1
      - Shortcut Key:  Press the key you want to use.  (A)
    - On the General tab:
      - Give the shortcut an appropriate name.
  - Log out and log in to make the shortkey work.
- Usage:
  - Select a continuous region in Excel.
  - CTRL+ALT+A 
  - Paste the results somewhere.

Generated SQL is compatible with SQL Server and Snowflake.  Not compatible with Oracle.

This should also work against any data of the same shape copied from other apps, like an HTML table on a web site or the output grid in SSMS.

#### Excel2-Table

Transforms data copied from a rectangular region in Excel into table syntax.

- Install and use:  See Excel2CTE

##### Excel2DokuwikiTable
Output is compatile with Dokuwiki
##### Excel2SimpleMachinesTable
Output is compatile with SimpleMachines bulletin board.  This is what Cognoise uses.
##### Excel2StackExchangeTable
Output is compatile with StackExchange

#### CheckMD5Sum
- Install:  Right-click | Send To | Send To
- Usage:
  - Copy the hash to the clipboard
  - Right-click on the file | Send To | CheckMD5Sum

<br /><br />

### Git
I usually don't do branching and merging in git.  Most of what I need is just pull and push (like SVN), so these tools work well for me:  
#### pull.bat
Pulls the remote repo to local repo.
- Install:  Right-click | Send To | Send To (see above)
- Usage:  Right-click | Send To | pull
- Note:  You may want to rename the shortcut (and maybe the bat file) "git pull" if you use more than one version-control product.

#### push.bat
Pushes changes in the local repo up to the remote repo.  
This asks for a commit message, then performs an add, commit, and push.  
- Install:  Right-click | Send To | Send To (see above)
- Usage:  Right-click | Send To | push
- Note:  You may want to rename the shortcut (and maybe the bat file) "git push" if you use more than one version-control product.

#### reset.bat
Overwrites the local repo from the remote repo.   
- Install:  Right-click | Send To | Send To (see above)
- Usage:  Right-click | Send To | reset
- Note:  You may want to rename the shortcut (and maybe the bat file) "git reset" if you use more than one version-control product.


#### tidy.bat
Uses tidy.exe (http://tidy.sourceforge.net/, https://api.html-tidy.org/tidy/tidylib_api_5.2.0/tidy_cmd.html) to make human-readable XML.  This is great for performing a diff between commits, especially if whatever is writing your XML tends to put everything on one line.
- Install:  Right-click | Send To | Send To (see above)
- Usage:  Select one or more files then:  Right-click | Send To | tidy
- Note:  You may want to rename the shortcut (and maybe the bat file) "tidy xml" if you want to modify a copy of it to tidy html.



<br /><br />

### Incomplete/Quirky
These ones are not full-featured or do strange things like open Excel to display output.  But that could be modified.

#### MSAD Groups per User.vbs
VBScript that accepts one user name, queries MS Active Directory, and displays all of the groups of which that user is a member.
- Produces an error if the user name is not found.
- Outputs to Excel
- Usage:  Double-click, enter the user name

#### MSAD Users per Group.vbs
VBScript that accepts one group name, queries MS Active Directory, and displays all of the membership list.
- Produces an error if the user name is not found.
- Outputs to Excel
- Usage:  Double-click, enter the group name

#### MSADGroupsPerUser.ps1
PowerShell script that accepts one user name, queries MS Active Directory, and displays all of the groups of which that user is a member.
- Produces an empty output if the user name is not found.
- Outputs to Excel
- Usage:  Right-click, Run with PowerShell, enter the user name

#### MSADUsersPerGroup.ps1
PowerShell script that accepts one group name, queries MS Active Directory, and displays all of the membership list.
- Produces an empty output if the user name is not found.
- Outputs to Excel
- Usage:  Right-click, Run with PowerShell, enter the group name

#### MSADCommonGroups.ps1
PowerShell script to identify groups of which all specified users are members.

#### MSADCloneGroups.ps1
PowerShell script to clone all groups whose names begin with a specified string to groups whose names begin with another specified string.
(There is currently no test to verify the strings differ.)

#### CompareFolders.bat
Compares the directory listing of two folders.
- Usage:  Drag and drop two folders onto the file.
- Usage (alternate):  Run from the command line:
    CompareFolders.bat "First Folder" SomeOtherFolder

#### fn.ps1
common functions for PowerShell scripts.

#### FileTypes
(folder)
Shows how to create seed files for new documents.
