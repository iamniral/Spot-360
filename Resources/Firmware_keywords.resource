*** Settings ***
Library    SerialLibrary
Library    String
Library    Process
Library    OperatingSystem
Resource   ../Locators/Android_Locators.resource


*** Variables ***
${OUTPUT_DIR}    ${CURDIR}/../Output
${PORT}          COM5          # Or /dev/ttyUSB0 on Linux
${BAUD}          115200
${TERMINATOR}    \r\n
${Auth_Code}     AT+MFGSECAUTH=1,d01QT`cxD=|#^A./


*** Keywords ***
Connect To Nordic Device
# 1. Clean up any existing port sessions first
    delete all ports
    Add Port    ${PORT}    baudrate=${BAUD}    timeout=2
    Open Port   ${PORT}
    Reset Input Buffer    ${PORT}
    Send AT Command    ${Auth_Code}

Send AT Command
    [Arguments]    ${command}
    # 1. Send the command
    Write Data     ${command}${TERMINATOR}    encoding=utf-8

    # 2. Read the response (currently coming in as Hex)
    ${hex_response} =  Read Until    ${TERMINATOR}

    # 3. Convert Hex to String (Removes spaces and decodes)
    ${clean_hex} =     Remove String    ${hex_response}    ${SPACE}
    ${bytes} =         Evaluate    bytes.fromhex('${clean_hex}')
    ${response} =      Evaluate    $bytes.decode('utf-8')

    Log    Decoded Response: ${response}
    RETURN    ${response}

Read AT command
    [Documentation]    Checks if the device responds to a basic AT ping.
    ${response} =    Send AT Command    AT+SOS?
    should contain     ${response}    ${Phone_Number}
    should contain     ${response}    ${First_Name}
    should contain     ${response}    ${Last_Name}

    # Should Be True     all(val in $response for val in [${Phone_Number}, ${First_Name}, ${Last_Name}])
