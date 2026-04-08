@smoke
Feature: Check Out Functionality
  As a user
  I want to login to the application
  and select items that I want to add to my cart
  and proceed to Check out

  Background:
    Given User is already logged in

  @positive
  Scenario: Select a product then Add to Cart and Checkout
    When User is on the Inventory page
    And User selects product "Sauce Labs Backpack"
    Then User can see the product description
    And User can click on the Add to Cart button and get the price
    Then the shopping cart badge updates to "1"
    When User clicks on the Shopping Cart Icon
    Then User should see items present in the cart
    When User clicks on the Checkout button
    Then User can see the Checkout: Your Information page
    And User can add the Shipping details
    When User clicks on the Continue button
    Then the subtotal should match the sum of added items
    And User clicks on the Finish button
    Then I can see the Confirmation Page with the message "Thank you for your order!"

  @positive
  Scenario: Add multiple products and verify cart total on checkout overview
    When User is on the Inventory page
    And User adds "Sauce Labs Backpack" to the cart
    And User adds "Sauce Labs Bike Light" to the cart
    Then the shopping cart badge updates to "2"
    When User clicks on the Shopping Cart Icon
    Then User should see items present in the cart
    When User clicks on the Checkout button
    Then User can see the Checkout: Your Information page
    And User can add the Shipping details
    When User clicks on the Continue button
    Then the subtotal should match the sum of added items
    And User clicks on the Finish button
    Then I can see the Confirmation Page with the message "Thank you for your order!"

  @positive
  Scenario: Remove an item from the cart before checkout
    When User is on the Inventory page
    And User adds "Sauce Labs Backpack" to the cart
    And User adds "Sauce Labs Bike Light" to the cart
    Then the shopping cart badge updates to "2"
    When User clicks on the Shopping Cart Icon
    And User removes "Sauce Labs Bike Light" from the cart
    Then the shopping cart badge updates to "1"
    And User should only see "Sauce Labs Backpack" in the cart

  @positive
  Scenario: User cancels checkout from Your Information page and returns to cart
    When User is on the Inventory page
    And User adds "Sauce Labs Backpack" to the cart
    When User clicks on the Shopping Cart Icon
    Then User should see items present in the cart
    When User clicks on the Checkout button
    Then User can see the Checkout: Your Information page
    And User clicks on the Cancel button on the Your Information page
    Then User should be redirected back to the Cart page
    And the cart should still contain "Sauce Labs Backpack"

  @positive
  Scenario: User cancels checkout from Overview page and returns to inventory
    When User is on the Inventory page
    And User adds "Sauce Labs Backpack" to the cart
    When User clicks on the Shopping Cart Icon
    And User clicks on the Checkout button
    Then User can see the Checkout: Your Information page
    And User can add the Shipping details
    When User clicks on the Continue button
    And User clicks on the Cancel button on the Overview page
    Then User should be redirected to the Inventory page

  @positive
  Scenario: User returns to inventory after successful checkout and cart is cleared
    When User is on the Inventory page
    And User adds "Sauce Labs Backpack" to the cart
    When User clicks on the Shopping Cart Icon
    And User clicks on the Checkout button
    Then User can see the Checkout: Your Information page
    And User can add the Shipping details
    When User clicks on the Continue button
    And User clicks on the Finish button
    Then I can see the Confirmation Page with the message "Thank you for your order!"
    When User clicks on the Back Home button
    Then User should be redirected to the Inventory page
    And the shopping cart badge should not be visible

  @negative
  Scenario: Checkout fails when all required shipping fields are empty
    When User is on the Inventory page
    And User adds "Sauce Labs Backpack" to the cart
    When User clicks on the Shopping Cart Icon
    And User clicks on the Checkout button
    Then User can see the Checkout: Your Information page
    When User clicks on the Continue button without filling details
    Then User should see an error message "Error: First Name is required"

  @negative
  Scenario Outline: Checkout fails when individual required fields are missing
    When User is on the Inventory page
    And User adds "Sauce Labs Backpack" to the cart
    When User clicks on the Shopping Cart Icon
    And User clicks on the Checkout button
    Then User can see the Checkout: Your Information page
    And User fills First Name as "<firstName>", Last Name as "<lastName>", Postal Code as "<postalCode>"
    When User clicks on the Continue button
    Then User should see an error message "<errorMessage>"

    Examples:
      | firstName | lastName | postalCode | errorMessage                     |
      |           | Doe      | 12345      | Error: First Name is required    |
      | John      |          | 12345      | Error: Last Name is required     |
      | John      | Doe      |            | Error: Postal Code is required   |




