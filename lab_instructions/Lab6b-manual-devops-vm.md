# Advanced Terraform on Azure — Lab6b Pipeline Automation - Manually deployed ADO VM

## Initiate DevOps Server VM Deployment

This instruction are supplemental to the full Lab6b instructions and are written to allow you to deploy your own ADO VM rather than relying on the Platform.qa.com hosted instance which will become unavailable two week after course attendance.

The deployment of a DevOps Server virtual machine takes approximately 20 minutes to complete. 

1. Review the deployment in **artifacts\ado-vm** and then update **terraform.tfvars** with your subscription id.

2. Run ..

```powershell
cd c:\qatfadvaz\artifacts\ado-vm
terraform init
terraform apply --auto-approve
```

3. The remaining configuration is broken down into five phases:

* Phase 1 – Complete the DevOps Server deployment 
* Phase 2 – Create the ADO Project and Environment Roots Repository 
* Phase 3 – Deploy Self Hosted ADO Pipeline Agent 
* Phase 4 – Create Azure Authentication for Pipelines 
* Phase 5 – Configure ADO Environments and Approvals 

### Phase 1 – Complete the DevOps Server deployment

1. Switch to the terminal session in which you deployed the DevOps Server VM. Once output is shown, switch to the Azure Portal and restart **vm-devops** in the resource group **rg-adoagent**

2. Wait two minutes for the **vm-devops** to fully restart

3. Access **vm-devops** over RDP (mstsc) using the output IP address shown and **azureuser/TF_P@ssw0rd_123** (Tip: Reduce the display configuration to a resolution lower than your vm display resolution to avoid ‘full-screen’ issues.)

4. Click **Yes** for Network discoverability.

5. Dismiss Server Manager (Any errors shown are benign 'delayed-start' services)

6. Navigate to and open Azure DevOps Server Express Administration Console

7. Navigate to Application Tier > Team Project Collections and select 'Configure Installed Features' ...

![Lab screenshot or diagram — source page 8](images/Lab6b-old-manual-devops-vm/p08-002.png)

8. Click on 'Start Wizard'

9. Select '**No, I don't want to participate**' under Help Improve Azure DevOps Server ...

![Lab screenshot or diagram — source page 8](images/Lab6b-old-manual-devops-vm/p08-003.png)

10. Click on **Next** twice and then select '**New Deployment - Advanced**' then **Next** ...

![Lab screenshot or diagram — source page 8](images/Lab6b-old-manual-devops-vm/p08-004.png)

11. Click **Next** confirming English

12. Click **Next**, confirming **vm-devops\SqlExpress** as the database

13. Click **Next**, confirming use of Local Service system account

14. For Web Site Settings, Select '**Edit Site Settings**'

15. Change the Public URL to '**https://vm-devops'**

16. Select the http bindings and click on **Edit**

17. Change the Type to '**https**'

18. Set the Host name as '**vm-devops**'

19. Uncheck 'Require Server Name Indication'

20. Verify your settings match those shown and Click OK ....

![Lab screenshot or diagram — source page 9](images/Lab6b-old-manual-devops-vm/p09-005.png)

21. Verify the Web Site Settings before clicking **Next** ...

![Lab screenshot or diagram — source page 9](images/Lab6b-old-manual-devops-vm/p09-006.png)

22. Uncheck 'Install and configure Search' then click Next

23. Click **Next**, confirming new collection name '**DefaultCollection**'

24. Review the settings ...

![Lab screenshot or diagram — source page 10](images/Lab6b-old-manual-devops-vm/p10-007.png)

25. Click Next

26. Readiness checks should complete successfully ..

![Lab screenshot or diagram — source page 10](images/Lab6b-old-manual-devops-vm/p10-008.png)

27. Click Configure

28. The Database configuration phase will take 6-10 minutes, grab a break ...

![Lab screenshot or diagram — source page 10](images/Lab6b-old-manual-devops-vm/p10-009.png)

![Lab screenshot or diagram — source page 11](images/Lab6b-old-manual-devops-vm/p11-010.png)

![Lab screenshot or diagram — source page 11](images/Lab6b-old-manual-devops-vm/p11-011.png)

29. Once complete, close the Server Configuration Wizard

30. Close the ADO Administration Console

31. Switch to your student desktop vm ...

32. Run notepad as administrator and open **c:\windows\system32\drivers\etc\host**

33. Add an entry for vm-devops {vm public ip of **your** vm-devops}

![Lab screenshot or diagram — source page 11](images/Lab6b-old-manual-devops-vm/p11-012.png)

34. Save the changes

35. Open a web browser session to **https://vm-devops**

36. You will receive a 'Your connection is not private' message

37. Click on 'Not secure' in the URL bar and select **Certificate details**

38. Select the Details tab and click on '**Export**'

39. Save vm-devops.crt to Downloads

40. Navigate to Downloads and double-click **vm-devops.crt**

41. Select Install Certificate > Local Machine >  Place all certificates .... > Trusted Root Certificate Authorities > Next > Finish

42. Bookmarking existing links as needed, Close your existing browser session, open a new one and browse to **https://vm-devops**

43. Log in using **azureuser/TF_P@ssw0rd_123**

## Create a PAT

44. Click your account Avatar > Security > New Token ..

![Lab screenshot or diagram — source page 12](images/Lab6b-old-manual-devops-vm/p12-013.png)

45. Name the token '**usertoken**', select 'All accessible organizations' and grant Full Access ..

![Lab screenshot or diagram — source page 12](images/Lab6b-old-manual-devops-vm/p12-014.png)

**Note**: In production environments, PAT scopes should be restricted according to the principle of least privilege.

46. Click Create

47. Copy the token and save it for later use

## Install tools

48. Switch back to the vm-devops RDP session

49. Open an elevated powershell session and run ..

```powershell
irm https://raw.githubusercontent.com/qatip/ado-bootstrap/main/stage1-install-tools.ps1 | iex
```

**For reference**. Scripts are at https://github.com/qatip/ado-bootstrap.git

50. VM will reboot

51. Wait one minute before reconnecting over RDP using **azureuser/TF_P@ssw0rd_123** 

52. Dismiss Server Manager if it opens

## Install and configure the agent

53. Open an elevated powershell session

```powershell
irm https://raw.githubusercontent.com/qatip/ado-bootstrap/main/stage2-install-agent.ps1 | iex
```

54. Paste in your PAT when prompted, allow the Pipelines Agent to download and then run 

``` powershell
./config.cmd
```

55. Configure as shown ….

* URL: 
```
https://vm-devops/DefaultCollection 
```
* Authentication type:
```
PAT
```
Paste your PAT
* Agent Pool: `{enter}` 
* Agent Name: `{enter}` 
* Work folder: {`enter}` 
* Run as Service: `Y` 
* Enable unrestricted: `Y` 
* User account: `{enter}` 
* Prevent service start: `N`

![Lab screenshot or diagram — source page 14](images/Lab6b-old-manual-devops-vm/p14-015.png)

56. You can now sign out of the RDP session

57. In your student-vm browser session, verify the agent is registered and online

![Lab screenshot or diagram — source page 14](images/Lab6b-old-manual-devops-vm/p14-016.png)

58. You can now return to the main lab6b instructions.


## Copyright

© 2026 QA Michael Coulling-Green. All rights reserved. These lab materials are provided as part of an authorised training course. Course attendees may reuse these materials for their own personal learning and reference outside of the training session. Unauthorised copying, redistribution, publication, or use of these materials to deliver training is prohibited without prior written permission from the author.
