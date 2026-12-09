local search = require "ipdata_v6"
search.LoadFile("ipv6_city.dat")

while true do
    print("请输入内容：")
    local input = io.read()
    local findIp = search.FindIP(input)
    print(findIp)
end
