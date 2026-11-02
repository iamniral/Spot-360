*** Settings ***
Library        AppiumLibrary
Resource       ../Locators/Android_Locators.resource
Resource       ../Resources/Android_resources.resource
Resource       ../Locators/Labels.resource
Library        DateTime

#Suite Teardown   UserManagementResources.Teardown Reset user permission

*** Test Cases ***
Verify that user is able to edit the contact
    Contact_Create_&_Edit
    Contact search
    Contact Edit
    Contact_Edit_First_Name
    Contact_Edit_Last_Name
    Contact_Edit_Phone_Number
    Contact_Edit_Country_Code