-- case sensitive, "is" is reserved
--[[
Multi line comments
]]
-- everything is global by default


-- variables : nil, boolean, number, string, userdata, function, thread, and table
local a = nil
local b = "John Doe"
local c =  true
local d = 10
local t = {name = "Bandhan", age = 20}
local co = coroutine.create(function() -- coroutine is globally avl variable. thread type variables
    print("Inside coroutine")
end)
local function do_something(x)
    print(x)
end

print(a, b, c, d, t.age, t.name, co, coroutine.resume(co))
--[[userdata (usually provided by C libraries)
We can’t directly create raw userdata in pure Lua easily,
but io.stdout is an example of userdata.
]]
print("userdata example:", io.stdout, type(io.stdout))
print(type(a), type(b), type(c), type(d), type(t), type(co))

do_something(10)
do_something(true)
do_something('John')

-- operators: almost same operators except ~=. it's !=
local varA = 3
local varB = 4
if (varA ~= varB) then
    print("varA is not same as varB")
end

print(3 ~= 3)
print(3 ~= 4)

-- string spread concat
local s = 'string'
print('it is a ' .. s)

-- math lib
print("random value: ", math.random())