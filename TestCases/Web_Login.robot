*** Settings ***
Library        SeleniumLibrary
Resource       ../Locators/Web_Locators.resource
Resource       ../Resources/Web_resources.resource
Resource       ../Locators/Labels.resource
Library        DateTime

#Suite Teardown   UserManagementResources.Teardown Reset user permission

*** Test Cases ***
Verify that the user is able to open the chrome in full screen and accept the cookies.
    [Tags]    TEST_CASE_51208
    Open findmespot On Browser
    Web.Scroll Element Into View     ${Cookies}
    web.Click Button  ${Cookies}   
    Sleep    2s
    web.Wait Until Element Is Visible  ${UserNameTextField}  ${StandardTimeout} 

Verify that user is able to login with valid credentials and redirects to the dashboard.
    [Tags]    TEST_CASE_51209
    web.Input Text   ${UserNameTextField}    ${UserName}
    web.Input Text   ${PasswordTextField}    ${Password}
    Web.Wait Until Element Is Visible   ${LoginButton}     ${StandardTimeout}
    web.Click Button   ${LoginButton}
   # Web.Wait Until Element Is Visible   ${Devices}     ${StandardTimeout}

Verify Add New Device Screen Navigation
    [Tags]    TEST_CASE_51210
    Web.Wait Until Element Is Visible   ${Addnewspotdevice}     ${StandardTimeout}
    web.Click Element     ${Addnewspotdevice}

Verify add the valid device details 
    [Tags]    TEST_CASE_51211
    Web.Wait Until Element Is Visible   ${ESN/UIDTextField}       ${StandardTimeout}
    Sleep   2s
    web.Input Text       ${ESN/UIDTextField}     ${ESN/UID} 
    Sleep  2s
    web.Input Text       ${AuthCodeTextField}      ${Auth_Code}
    web.Input Text       ${DeviceName}      ${Nameofdevice}  
    Web.Click Button     ${ClickNextButton}

Verify that user is able to redirects to the plan page and select the plan
    [Tags]    TEST_CASE_51212
    Web.Wait Until Element Is Visible   ${PlanPageHeader}       ${StandardTimeout}
    Web.Wait Until Element Is Visible   ${SelectedPlanCard}     ${StandardTimeout}
    Web.Wait Until Element Is Visible   ${ClickNextButton1}     ${StandardTimeout}
    Web.Scroll Element Into View        ${ClickNextButton1}
    Wait Until Keyword Succeeds    5x    1s    Web.Click Element    ${ClickNextButton1} 
    Sleep    10s

Verify OxR member form does not proceed when all fields are empty
    [Tags]  OXR_NEGATIVE
    Web.Wait Until Element Is Visible   ${OxRMemberFormHeader}     ${StandardTimeout}
    Click OxR Next And Verify Still On Member Page
    Web.Wait Until Page Contains Element    ${OxRMemberHeaderError}    ${StandardTimeout}
    OxR Field Error Should Be    ${LocMemberFirstName}    ${ErrEmptyFirstName}
    OxR Field Error Should Be    ${LocMemberLastName}     ${ErrEmptyLastName}
    OxR Field Error Should Be    ${LocMemberCountry}      ${ErrEmptyCountry}
    OxR Field Error Should Be    ${LocMemberEmail}        ${ErrEmptyEmail}
    OxR Field Error Should Be    ${LocMemberPhone}        ${ErrEmptyPhone}
    OxR Field Error Should Be    ${LocMemberAddress1}     ${ErrEmptyAddress}
    OxR Field Error Should Be    ${LocMemberCity}         ${ErrEmptyCity}
    # Valid data for the next checks; each one breaks a single field and puts it back
    Fill OxR Member Form With Valid Data

Verify OxR member form shows error when First Name is empty
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberFirstName}    ${EMPTY}    ${ErrEmptyFirstName}    ${MemberFirstName}

Verify OxR member form shows error when Last Name is empty
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberLastName}    ${EMPTY}    ${ErrEmptyLastName}    ${MemberLastName}

Verify OxR member form shows error when State is empty
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberState}    ${EMPTY}    ${EMPTY}    ${EMPTY}
    Select OxR State

Verify OxR member form shows error when Country is empty
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberCountry}    ${EMPTY}    ${ErrEmptyCountry}    ${EMPTY}
     # Changing Country can reset State, so pick both again
    Wait Until Keyword Succeeds    5x    2s    Select OxR Country Until State Appears
    Select OxR State

Verify OxR member form shows error when Email is empty
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberEmail}    ${EMPTY}    ${ErrEmptyEmail}    ${MemberEmail}

Verify OxR member form shows error for invalid Email
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberEmail}    ${InvalidMemberEmail}    ${ErrInvalidEmail}    ${MemberEmail}

Verify OxR member form shows error when Phone is empty
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberPhone}    ${EMPTY}    ${ErrEmptyPhone}    ${MemberPhone}

Verify OxR member form shows error when Phone starts with 0
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberPhone}    ${MemberPhoneStartsWithZero}    ${ErrInvalidPhone}    ${MemberPhone}

Verify OxR member form shows error when Phone is less than 10 digits
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberPhone}    ${MemberPhoneTooShort}    ${ErrInvalidPhone}    ${MemberPhone}

Verify OxR member form shows error when Phone has letters
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberPhone}    ${MemberPhoneWithLetters}    ${ErrInvalidPhone}    ${MemberPhone}

Verify OxR member form shows error when Address 1 is empty
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberAddress1}    ${EMPTY}    ${ErrEmptyAddress}    ${MemberAddress1}

Verify OxR member form shows error when City is empty
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberCity}    ${EMPTY}    ${ErrEmptyCity}    ${MemberCity}

Verify OxR member form shows error for invalid Postal Code
    [Tags]    OXR_NEGATIVE
    Verify OxR Field Error    ${LocMemberPostalCode}    ${InvalidMemberPostalCode}    ${EMPTY}    ${MemberPostalCode}

Verify Overwatch X Rescue member details and navigate to Select Mapping
    [Tags]    TEST_CASE_51213
    Web.Wait Until Element Is Visible   ${OxRMemberFormHeader}     ${StandardTimeout}
    Fill OxR Member Form With Valid Data
    Web.Scroll Element Into View        ${OxRNextButton}
    Wait Until Keyword Succeeds    5x    1s    Web.Click Element    ${OxRNextButton}
    Web.Wait Until Element Is Visible   ${SelectMappingHeader}     ${StandardTimeout}

Verify Select Mapping Next navigates to Additional Services
    [Tags]    TEST_CASE_51214
    Web.Wait Until Element Is Visible   ${SelectMappingHeader}         ${StandardTimeout}
    Web.Wait Until Element Is Visible   ${SelectMappingNextButton}     ${StandardTimeout}
    Web.Scroll Element Into View        ${SelectMappingNextButton}
    Wait Until Keyword Succeeds    5x    1s    Web.Click Element    ${SelectMappingNextButton}
    Web.Wait Until Element Is Visible   ${AdditionalServicesHeader}    ${StandardTimeout}

Verify Additional Services Decline options and navigate to Emergency Contacts
    [Tags]    TEST_CASE_51215
    Web.Wait Until Element Is Visible   ${AdditionalServicesHeader}        ${StandardTimeout}
    Web.Click Element    ${DeclineProductReplacement}
    Web.Click Element    ${DeclineSpotRAP}
    Web.Wait Until Element Is Visible   ${AdditionalServicesNextButton}    ${StandardTimeout}
    Web.Scroll Element Into View        ${AdditionalServicesNextButton}
    Wait Until Keyword Succeeds    5x    1s    Web.Click Element    ${AdditionalServicesNextButton}
    Web.Wait Until Element Is Visible   ${EmergencyContactsHeader}         ${StandardTimeout}

Verify Emergency Contacts details are filled
    [Tags]    TEST_CASE_51216
    Web.Wait Until Element Is Visible   ${EmergencyContactsHeader}     ${StandardTimeout}
    Web.Input Text       ${LocPrimaryContactName}       ${PrimaryContactName}
    Select Country Autocomplete Option    ${LocPrimaryContactCountry}    ${LocPrimaryContactCountryOption}
    Web.Input Text       ${LocPrimaryContactPhone}      ${PrimaryContactPhone}
    Web.Input Text       ${LocSecondaryContactName}     ${SecondaryContactName}
    Select Country Autocomplete Option    ${LocSecondaryContactCountry}    ${LocSecondaryContactCountryOption}
    Web.Input Text       ${LocSecondaryContactPhone}    ${SecondaryContactPhone}
    Web.Scroll Element Into View        ${EmergencyContactsNextButton}
    Wait Until Keyword Succeeds    5x    1s    Web.Click Element    ${EmergencyContactsNextButton}
    Web.Wait Until Element Is Visible   ${ReviewPaymentHeader}     ${StandardTimeout}

Verify that browser should be closed.
    [Tags]   TEST_CASE_51218
    Web.Close All Browsers

    