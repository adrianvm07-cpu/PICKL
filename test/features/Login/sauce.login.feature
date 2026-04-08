@smoke
Feature: Login Functionality
  As a user
  I want to login to the application
  So that I can access secure pages

  Background:
    Given I am on the login page

  @positive
  Scenario: Successful login with valid credentials
    When I enter username "standard_user"
    And I enter password "secret_sauce"
    And I click the login button
    Then I check if the "Products" heading is displayed

  @negative
  Scenario: Failed login with invalid username
    When I enter username "invaliduser"
    And I enter password "SuperSecretPassword!"
    And I click the login button
    Then I should see an error message "Epic sadface: Username and password do not match any user in this service"
    Then I should remain on the login page

  @negative
  Scenario: Failed login with invalid password
    When I enter username "standard_user"
    And I enter password "wrongpassword"
    And I click the login button
    Then I should see an error message "Epic sadface: Username and password do not match any user in this service"
    Then I should remain on the login page

  @negative
  Scenario: Failed login with empty credentials
    When I enter username ""
    And I enter password ""
    And I click the login button
    Then I should see an error message "Epic sadface: Username is required"
    Then I should remain on the login page

  @negative
  Scenario: Failed login with empty password
    When I enter username "standard_user"
    And I enter password ""
    And I click the login button
    Then I should see an error message "Epic sadface: Password is required"
    Then I should remain on the login page

  @negative
  Scenario: Locked out user cannot login
    When I enter username "locked_out_user"
    And I enter password "secret_sauce"
    And I click the login button
    Then I should see an error message "Epic sadface: Sorry, this user has been locked out."
    Then I should remain on the login page

  @positive
  Scenario: Problem user can login successfully
    When I enter username "problem_user"
    And I enter password "secret_sauce"
    And I click the login button
    Then I check if the "Products" heading is displayed

  @positive
  Scenario: Performance glitch user can login successfully
    When I enter username "performance_glitch_user"
    And I enter password "secret_sauce"
    And I click the login button
    Then I check if the "Products" heading is displayed

  @positive
  Scenario: Error user can login successfully
    When I enter username "error_user"
    And I enter password "secret_sauce"
    And I click the login button
    Then I check if the "Products" heading is displayed

  @positive
  Scenario: Visual user can login successfully
    When I enter username "visual_user"
    And I enter password "secret_sauce"
    And I click the login button
    Then I check if the "Products" heading is displayed

  @positive
  Scenario Outline: All valid users can login successfully
    When I enter username "<username>"
    And I enter password "secret_sauce"
    And I click the login button
    Then I check if the "Products" heading is displayed

    Examples:
      | username                |
      | standard_user           |
      | problem_user            |
      | performance_glitch_user |
      | error_user              |
      | visual_user             |

