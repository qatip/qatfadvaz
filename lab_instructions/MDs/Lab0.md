# Advanced Terraform on Azure — Lab0 - Lab Setup

*Source revision: Version 1.0.1 20/07/26 mcgreen@qa.com*

## Lab Objectives

In this lab, you will:

- Launch and configure Visual Studio Code (VSC) in your lab virtual machine ahead of running subsequent labs

- Access Azure using provided credentials.

## Teaching Points

This lab will configure your lab environment. The environment has a time limit of 36 hours after which it will be decommissioned. Use the ‘Pause’ option at the end of each days training to ensure that the environment remains consistent for the entire duration of the course. If the lab expires, ends or is restarted, you may have to perform steps previously completed before progressing further.

![Lab screenshot or diagram — source page 1](images/Lab0/p01-001.png)

## Before you begin

These instructions assume you have accessed the QA Portal and have followed the instructions provided there. You should therefore have this screen in front of you before proceeding…

![Lab screenshot or diagram — source page 1](images/Lab0/p01-002.png)

## Task1 Set up your Lab environment

![Lab screenshot or diagram — source page 2](images/Lab0/p02-003.png)

1. Open VSC  from the taskbar

2. Verify that the Hashicorp Terraform and VSCode VSC extensions are installed

3. Verify **c:\qatfadvaz** has been added to Explorer;

![Lab screenshot or diagram — source page 2](images/Lab0/p02-004.png)

These class files are available at **https://github.com/qatip/qatfadvaz.git** for post- class use.

## Task 2 Logging into Azure

4. Open a new web browser tab and login to the Azure Portal using ‘**Work or School’** and your provided lab credentials. Select ‘**This app only’** for device registration.

5. Complete the one-off Multi Factor Authentication setup and then close the dialog box. You can use the Microsoft Authenticator OR select ‘Set-up a different authenication app’ …

![Lab screenshot or diagram — source page 2](images/Lab0/p02-005.png)

![Lab screenshot or diagram — source page 2](images/Lab0/p02-006.png)

Note down your subscription id, you will need it during future labs.

6. When required to run Terraform commands from the IDE terminal, you will need to authenticate to Azure unless you already have an active session.

7. Type “`az login`” in your terminal session.

8. A dialog box should open, possibly behind VSC if in full-screen.

9. Use credentials provided by your instructor to log in, along with your MFA code.

10. Return to VSC and press enter to accept the proposed default tenant and subscription.

11. As you will need to supply credential throughout the course, it is recommended that you create a test document containing your username, password and subscription id. Use `az account show` to display your subscription id.

## Task 3 Arranging your remote desktop

12. In order to avoid the frustration of desktop clutter, it is suggested you arrange your desktop as shown below. In this way you can easily switch between your web browser, in which you can view your course manual, lab instructions, the Azure portal and any other web resources, and the VSC interface, in which you will create, and action terraform files.

![Lab screenshot or diagram — source page 3](images/Lab0/p03-007.png)

View the lab instructions within VSC or through a browser tab

## Congratulations, you have completed this lab

**Copyright**

© 2026 QA Michael Coulling-Green. All rights reserved. These lab materials are provided as part of an authorised training course. Course attendees may reuse these materials for their own personal learning and reference outside of the training session. Unauthorised copying, redistribution, publication, or use of these materials to deliver training is prohibited without prior written permission from the author.
