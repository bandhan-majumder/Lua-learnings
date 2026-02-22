-- ex: 1

local b = nil
print(type(b) == nil) -- false cause type(x) always returns a string. so it's 'nil' == nil

-- ex: 2
local bool = false
local noBool = 10

local function isBoolean(v)
    return v == true or v == false
end

print("Is this a boolean function? : ", isBoolean(bool))
print("Is this a boolean function? : ", isBoolean(noBool))

-- ex: 3
local person = { name = 'John', age = nil}
globalAge = 10 -- global variable

local function setAge (x)
    if type(x) ~= "nil" and type(x) =="number" then
        person.age = x
    else
         person.age = globalAge
    end
end

setAge(20)
print(person.age)
setAge()
print(person.age)

-- ex: 4
-- a % b = a - floor(a / b) * b . it's done to ensure a & b has always the same sign as b
for i = -10, 10 do
    print(i, i % 3)
end

-- ex: 5

local function calculate_r(h, deg)
    local rad = math.rad(deg)   -- converts degrees → radians
    return h * math.tan(rad)
end

local function volume_of_right_circular_cone(h, deg)
    local cal_r = calculate_r(h, deg)
    local vol = 1/3 * (math.pi * (cal_r * cal_r )* h)
    return vol;
end

print("Volume of 60 deg, 20 height: ", volume_of_right_circular_cone(20, 60))

