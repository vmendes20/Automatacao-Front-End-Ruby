class HomePage < SitePrism::Page
    element :userName, :xpath, "//p[text()='Victor Teste']"
    element :navBarHome, "button[aria-label*='Início']"
    
    def checkLoginSuccessful
        expect(userName.text).to eql "Victor Teste"
        expect(navBarHome.text).to eql "Início"
        expect(page).to have_text ("Eu")
    end
        

end