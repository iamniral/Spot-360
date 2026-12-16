*** Variables ***
#####Login#######
${FindmespotURL}                  https://myaccounttest.findmespot.com/login
${StandardTimeout}                    30
${UserName}                           amank737
${Password}                           Test12345
${Delay30seconds}                     10s
${Delay10seconds}                     5s
${ESN/UID}                           010006134737
${Auth_Code}                         84506354
${Nameofdevice}                      device-737
${MemberFirstName}                   Jil
${MemberLastName}                    Shah
${MemberCountry}                     United States of America
${MemberState}                       Alabama
${MemberEmail}                       jil@gmail.com
${MemberPhone}                       9876543210
${MemberAddress1}                    NYC Road
${MemberCity}                        New York
${MemberPostalCode}                  10000-0000
${PrimaryContactName}                Jil Shah
${PrimaryContactPhone}               9898563214
${SecondaryContactName}              DJ Shah
${SecondaryContactPhone}             8956521456
#####OxR Member negative data#######
${InvalidMemberEmail}                jil@
${MemberPhoneStartsWithZero}         0123456789
${MemberPhoneTooShort}               98765
${MemberPhoneWithLetters}            abcdefghij
${InvalidMemberPostalCode}           abc
${ErrInvalidEmail}                   Please enter valid email.
${ErrInvalidPhone}                   Invalid number: must be 10 digits, and cannot start with 0 or 1.
${ErrEmptyAddress}                   Please enter address
${ErrEmptyCity}                      Please enter city
${ErrEmptyFirstName}                 Please enter first name
${ErrEmptyLastName}                  Please enter last name
${ErrEmptyCountry}                   Please select Country
${ErrEmptyEmail}                     Please enter Email
${ErrEmptyPhone}                     Please enter Phone Number
