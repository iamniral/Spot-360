*** Settings ***
Library        SeleniumLibrary    run_on_failure=Web.Capture Page Screenshot    WITH NAME    Web
Resource       ../Locators/Web_Locators.resource
Resource       ../Locators/Labels.resource

*** Variables ***
${windowScreenWidth}     1920
${windowScreenHighth}    1080
${StandardTimeout}       30s


*** Keywords ***
Open findmespot On Browser
    Web.Open Browser    https://myaccounttest.findmespot.com/login    chrome
    Web.Set Window Size    ${windowScreenWidth}    ${windowScreenHighth}
    Web.Maximize Browser Window
    Web.Wait Until Element Is Visible    ${LoginButton}

Select OxR Country Until State Appears
    Web.Scroll Element Into View    ${LocMemberCountry}
    Web.Click Element    ${LocMemberCountry}
    Web.Wait Until Element Is Visible    ${LocMemberCountryOption}    ${StandardTimeout}
    Web.Scroll Element Into View    ${LocMemberCountryOption}
    Web.Click Element    ${LocMemberCountryOption}
    ${selected}=    Run Keyword And Return Status    Web.Wait Until Element Is Visible    ${LocMemberState}    5s
    Run Keyword If    ${selected}    Return From Keyword
    Web.Click Element    ${LocMemberCountry}
    Web.Wait Until Element Is Visible    ${LocMemberCountryOption}    ${StandardTimeout}
    Web.Press Keys    ${LocMemberCountry}    RETURN
    Web.Wait Until Element Is Visible    ${LocMemberState}    10s

Select OxR State
    Web.Scroll Element Into View    ${LocMemberState}
    Web.Click Element    ${LocMemberState}
    Web.Wait Until Element Is Visible    ${LocMemberStateOption}    ${StandardTimeout}
    Web.Scroll Element Into View    ${LocMemberStateOption}
    Web.Click Element    ${LocMemberStateOption}

Select Country Autocomplete Option
    [Arguments]    ${country_input}    ${country_option}
    Web.Scroll Element Into View    ${country_input}
    Web.Click Element    ${country_input}
    Web.Wait Until Element Is Visible    ${country_option}    ${StandardTimeout}
    Web.Scroll Element Into View    ${country_option}
    Web.Click Element    ${country_option}
    ${still_open}=    Run Keyword And Return Status    Web.Element Should Be Visible    ${country_option}
    Run Keyword If    ${still_open}    Web.Press Keys    ${country_input}    RETURN

Fill OxR Member Form With Valid Data
    Web.Input Text       ${LocMemberFirstName}      ${MemberFirstName}
    Web.Input Text       ${LocMemberLastName}       ${MemberLastName}
    Wait Until Keyword Succeeds    5x    2s    Select OxR Country Until State Appears
    Select OxR State
    Web.Input Text       ${LocMemberEmail}          ${MemberEmail}
    Web.Input Text       ${LocMemberPhone}          ${MemberPhone}
    Web.Input Text       ${LocMemberAddress1}       ${MemberAddress1}
    Web.Input Text       ${LocMemberCity}           ${MemberCity}
    Web.Input Text       ${LocMemberPostalCode}     ${MemberPostalCode}

Click OxR Next And Verify Still On Member Page
    Web.Scroll Element Into View        ${OxRNextButton}
    Wait Until Keyword Succeeds    5x    1s    Web.Click Element    ${OxRNextButton}
    Sleep    2s
    Web.Element Should Be Visible       ${OxRMemberFormHeader}
    Web.Element Should Not Be Visible   ${SelectMappingHeader}

Verify OxR Field Error
    [Documentation]    Puts ${bad_value} in one field (empty = clear it), clicks Next, checks the field's
    ...    error shows and the page does not move on, then puts the valid value back.
    ...    ${expected_error} empty = only check that some error text shows.
    ...    ${valid_value} empty = caller puts the value back (used for the Country/State dropdowns).
    [Arguments]    ${field}    ${bad_value}    ${expected_error}    ${valid_value}
    Web.Scroll Element Into View    ${field}
    # ponytail: CTRL+a is for Windows; use COMMAND+a if this runs on a Mac
    Web.Press Keys    ${field}    CTRL+a    BACKSPACE
    Run Keyword If    '''${bad_value}''' != '${EMPTY}'    Web.Input Text    ${field}    ${bad_value}
    Web.Press Keys    ${field}    TAB
    Click OxR Next And Verify Still On Member Page
    OxR Field Error Should Be    ${field}    ${expected_error}
    Run Keyword If    '''${valid_value}''' != '${EMPTY}'    Web.Input Text    ${field}    ${valid_value}


OxR Field Error Should Be
    [Documentation]    Checks the red error text under ${field}. ${expected_error} empty = any text is fine.
    [Arguments]    ${field}    ${expected_error}
    ${error}=    Set Variable    ${field}/ancestor::*[self::spotma-input or self::spotma-autocomplete][1]//p[contains(@class,'input-error')]
    Web.Wait Until Page Contains Element    ${error}\[normalize-space()]    ${StandardTimeout}
    Run Keyword If    '''${expected_error}''' != '${EMPTY}'    Web.Element Should Contain    ${error}    ${expected_error}