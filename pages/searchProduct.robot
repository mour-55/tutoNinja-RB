***Settings***
Library  SeleniumLibrary
Resource  ../conf/setup_teardown.robot

***Variables***
${xpath.search_product_input}  //input[@id="input-search"] 
${xpath.search_product_category}  //select[@name="category_id"]
${xpath.search_product_button}  //input[@id="button-search"]
${xpath.result_product_search}  //div[@class="product-thumb"]//a[text()="MacBook Air"]
${xpath.no_product_message}  //div[@id="content"]//p[text()= "There is no product that matches the search criteria."]


***Keywords***
enter product name  
    SeleniumLibrary.Input Text  ${xpath.search_product_input}  ${product}

select all categories
    SeleniumLibrary.Select From List By Label  ${xpath.search_product_category}  ${all-categories}
    Sleep  2s
    
select product category
    SeleniumLibrary.Select From List By Label  ${xpath.search_product_category}  ${category}
    Sleep  2s

select wrong category
    SeleniumLibrary.Select From List By Label  ${xpath.search_product_category}  ${wrong-category}
    Sleep  2s

click on search button
    SeleniumLibrary.Click Element  ${xpath.search_product_button}
    Sleep  1s

product displayed in search results
    SeleniumLibrary.Page Should Contain  ${product}  message=product not found in search results
    Sleep  2s

product not displayed in search results
    SeleniumLibrary.Page Should Not Contain Element  ${product}  product found in search

message displayed selecting wrong category
    SeleniumLibrary.Page Should Contain Element  ${xpath.no_product_message}  No message displayed for no matching products
    Sleep  2s



    

