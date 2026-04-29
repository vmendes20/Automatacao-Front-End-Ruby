class LoginPage < SitePrism::Page 
    
    set_url 'http://www.linkedin.com/'
    element :entrarButton, "[data-test-id='home-hero-sign-in-cta']"
    element :emailField, :id, "username"
    element :passwordField, :id, "password"
    element :loginButton, :css, "button[type='submit']"

    def userLogin(email, password)
            entrarButton.click
            emailField.set(email)
            passwordField.set(password)
            loginButton.click
    end


end
