# DS-Lua
A public library for Data Science applications in Lua

Example:

```{lua}

dofile("ds_lua.lua")

a = {}
for i=1,20 do a[i]=i end
b = {}
for i=1,20 do b[i]=i*2 end
c = {}
for i=1,20 do c[i]=i^2 end

df = {a,b,c}


print("Let's see the whole data frame")

dslua.print_df(df)


print("Let's see only the first rows")

dslua.head(df)

print("Now the tail")

dslua.tail(df)


```
