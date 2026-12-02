Feature: Dependency security version checks
  As a developer maintaining SAAS-Wrapper
  I want to verify that vulnerable dependencies are upgraded to patched versions
  So that known CVEs do not regress in future updates

  Scenario: react-router-dom is patched to at least 7.18.2
    Given I read the package-lock.json
    When I look up the version of "react-router-dom" under "node_modules/react-router-dom"
    Then the version should be at least "7.18.2"

  Scenario: react-router-dom is not the vulnerable 6.30.4
    Given I read the package-lock.json
    When I look up the version of "react-router-dom" under "node_modules/react-router-dom"
    Then the version should not equal "6.30.4"

  Scenario: Any installed copy of ip-address is patched
    Given I read the package-lock.json
    Then every installed copy of "ip-address" should be at least "10.4.0"

  Scenario: undici is patched to at least 8.12.2
    Given I read the package-lock.json
    When I look up the version of "undici" under "node_modules/undici"
    Then the version should be at least "8.12.2"

  Scenario: undici is not the vulnerable 7.18.2
    Given I read the package-lock.json
    When I look up the version of "undici" under "node_modules/undici"
    Then the version should not equal "7.18.2"

  Scenario: brace-expansion in glob is patched to at least 5.0.9
    Given I read the package-lock.json
    When I look up the version of "brace-expansion" under "node_modules/glob/node_modules/brace-expansion"
    Then the version should be at least "5.0.9"

  Scenario: brace-expansion under glob is not the vulnerable 5.0.5
    Given I read the package-lock.json
    When I look up the version of "brace-expansion" under "node_modules/glob/node_modules/brace-expansion"
    Then the version should not equal "5.0.5"

  Scenario: the direct basic-ftp dependency is patched to at least 6.2.4
    Given I read the package-lock.json
    When I look up the version of "basic-ftp" under "node_modules/basic-ftp"
    Then the version should be at least "6.2.4"

  Scenario: sharp is patched to at least 0.35.4
    Given I read the package-lock.json
    When I look up the version of "sharp" under "node_modules/sharp"
    Then the version should be at least "0.35.4"

  Scenario: sharp is not the vulnerable 0.35.0
    Given I read the package-lock.json
    When I look up the version of "sharp" under "node_modules/sharp"
    Then the version should not equal "0.35.0"

  Scenario: Browser tooling does not install extract-zip
    Given I read the package-lock.json
    Then the lockfile should contain no installation of "extract-zip"
