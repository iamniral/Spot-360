*** Settings ***
Library        AppiumLibrary
Resource       ../Locators/Android_Locators.resource
Resource       ../Resources/Android_resources.resource
Resource       ../Locators/Labels.resource
Library        DateTime

#Suite Teardown   UserManagementResources.Teardown Reset user permission

*** Test Cases ***
Verify that the user is able to import and search Contact.
    login Spot App
    Navigate contact screen
    Add contact
    Import_contact
    Import_contact_pop_up
    Select_Import_Contact
    Import_contact_button
    Save Contact
    Import_Contact_Search