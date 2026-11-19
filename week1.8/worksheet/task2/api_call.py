
import httpx
import pandas as pd

base_url = "https://dummyjson.com/"

content = "products/search?q=apple"

url = base_url + content  # API request

response = httpx.get(url)   # API call

print(response.status_code)   # HTTP response

content = response.json()   # JSON data

products = content['products']

df = pd.DataFrame(products)

print(len(df))
