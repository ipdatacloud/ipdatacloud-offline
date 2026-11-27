# 产品能力总览

## 一、离线 IP 库

### 1.1 能做什么

面向内网、批量与隐私敏感场景。加载本地数据文件完成查询，查询过程数据不出本地。IPv4 与 IPv6 分别提供对应版本的数据文件与示例。

离线 IP 库以本地数据文件交付，按授权层级提供位置与网络属性字段。交付规格如下。

| 项目 | 规格 |
| --- | --- |
| 交付格式 | DCDB、CSV、TXT、定制格式；支持私有化部署 |
| 地址类型 | IPv4 / IPv6 分别交付对应版本的数据文件 |
| 更新频率 | 日更、周更、月更、定制更新 |
| 语言 | 中文、英文、定制语言 |
| 字段层级 | 国家、省、市、区县、街道及经纬度、行政区码、运营商、时区、邮编 |
| 接入文档 | `https://gitee.com/ipdatacloud_admin/ipdatacloud` |

IP归属地 字段定义如下。离线库按授权层级覆盖国家、省、市、区县、街道、经纬度、运营商、时区、邮编与行政区码等维度，IPv4 与 IPv6 分别交付对应版本的数据文件。

**IP归属地**

`data.location` 里 IPv4 的字段如下。

| 字段 | 含义 |
| --- | --- |
| `continent` | 所属七大洲 |
| `country` | 国家 |
| `country_code` | 国家英文简写 |
| `province` | 省份 |
| `city` | 城市 |
| `district` | 区县 |
| `street` | 街道 |
| `longitude` | 经度 |
| `latitude` | 纬度 |
| `area_code` | 行政区码 |
| `isp` | 运营商 |
| `time_zone` | 时区 |
| `elevation` | 海拔 |
| `weather_station` | 气象站 |
| `zip_code` | 邮编 |
| `city_code` | 城市代码 |
| `ip` | 查询的 IP 地址 |

`multi_street` 子字段有 `lng` 经度、`lat` 纬度、`province` 省份、`city` 城市、`district` 区县、`street` 街道、`zip_code` 邮编、`radius` 范围半径。IPv6 字段与 IPv4 基本一致，少了 `street` 与 `multi_street`，其余相同。

完整返回示例：

```json
{
  "code": 200,
  "data": {
    "location": {
      "area_code": "320311",
      "city": "徐州",
      "city_code": "0516",
      "continent": "亚洲",
      "country": "中国",
      "country_code": "CN",
      "district": "泉山",
      "elevation": "40",
      "ip": "180.124.68.28",
      "isp": "电信",
      "latitude": "34.214855",
      "longitude": "117.169163",
      "province": "江苏",
      "street": "双山路",
      "time_zone": "Asia/Shanghai",
      "weather_station": "CHXX0437",
      "zip_code": "221000"
    }
  },
  "msg": "success"
}
```

字段按授权层级与精度档位开放（城市 / 区县 / 街道），街道级字段需对应授权层级；海外 IP 的 `district` 与 `zip_code` 可能返回空值。以下精简结构便于对照字段，解析时须对可选字段做兜底，避免单字段缺失导致整条记录解析失败。

```json
{
  "code": 200,
  "msg": "success",
  "data": {
    "version": "IPv4",
    "country": "中国",
    "province": "江苏省",
    "city": "徐州市",
    "district": "泉山区",
    "street": "双山路",
    "longitude": "117.169163",
    "latitude": "34.214855",
    "isp": "电信",
    "zip_code": "221000",
    "time_zone": "Asia/Shanghai"
  }
}
```

**IP风险画像**

`data.risk` 里的字段如下。

| 字段 | 含义 |
| --- | --- |
| `proxy` | 是否代理，无代理时该字段为空 |
| `risk_tag` | 风险标签，JsonObject |
| `risk_score` | 风险评分，按风险证据、标签、代理类型发生时间与类型综合评分，可按行业风控定制 |
| `risk_level` | 风险等级，按评分划分，可按行业定制 |
| `mb_rate` | 秒拨概率，0% 到 100%，越高越可能存在秒拨行为 |
| `real` | 真人概率，0% 到 99%，接近 0 更趋近机器行为 |

`risk_tag` 子字段有 `label` 风险标签、`label_name` 风险标签名称、`last_time` 最近一次发生时间（格式 `yyyy-MM-dd HH:mm:ss`）。

风险标签 `label` 取值：垃圾注册、短信轰炸、黄牛、薅羊毛、垃圾信息、网络异常设备、篡改设备、虚假设备、高危设备、疑似虚假号码、疑似高危状态号码、高风险手机号、网络爬虫、端口扫描、匿名通信、hosing（机房 / 云服务商 IP）、tor、relay（Apple Private Relay 等）。

返回示例：

```json
{
  "code": 200,
  "data": {
    "risk": {
      "mb_rate": "0.00%",
      "proxy": "是",
      "real": "51%",
      "risk_level": "中风险",
      "risk_score": 90,
      "risk_tag": [{"label": "highRiskDevice", "label_name": "高危设备", "last_time": "2024-05-10 12:17:26"}]
    }
  },
  "msg": "success"
}
```

**IP应用场景**

`data.scenes` 里的字段如下。

| 字段 | 含义 |
| --- | --- |
| `isp` | 运营商 |
| `usage_type` | 应用场景类型 |
| `ASN` | ASN 号，示例 JSON 里写作 `asn` |

`usage_type` 覆盖 20 余种应用场景类型，取值与含义如下：ANY 任播网络、CDN 内容分发、DNS 域名解析、EDU 教育机构、GTW 企业专线、GOV 政府机构、DYN 家庭宽带、IDC 数据中心、IXP 交换中心、MOB 移动网络（2G / 3G / 4G / 5G 基站出口）、NET 基础设施、ORG 组织机构、SAT 卫星通信、BOGON 保留 IP、AUR 已分配 - 未路由、RNU 已路由 - 未使用、UND 未分配 IP、WLA WLAN 热点、DDT 专用出口、USE 已使用。

返回示例：

```json
{"code":200,"data":{"scenes":{"asn":"AS4134","isp":"电信","usage_type":"家庭宽带"}},"msg":"success"}
```

**IP真人识别**

`data` 里的字段如下。

| 字段 | 含义 |
| --- | --- |
| `mb_rate` | 秒拨概率，0% 到 100% |
| `real` | 真人概率，0% 到 99% |
| `isp` | 互联网提供商 |
| `asn` | ASN 号 |

返回示例：

```json
{"code":200,"data":{"asn":"AS4134","isp":"电信","mb_rate":"0.00%","real":"52%"},"msg":"success"}
```

**IP代理识别**

`data.proxy` 里的字段如下。

| 字段 | 含义 |
| --- | --- |
| `is_proxy` | 是否代理，无代理时该字段为空 |
| `proxy` | 代理类型 |
| `proxy_time` | 最近代理发生时间 |

代理类型取值，`tor`（加密三重代理，节点快速动态变化）、`vpn`（专用线路或隧道）、`proxy`（普通网络代理）、`relay`（专用中继，如 Apple Private Relay）、`hosting`（数据中心类型）。

返回示例：

```json
{"code":200,"data":{"proxy":{"is_proxy":"是","proxy":"vpn","proxy_time":"2024-05-13 09:05:58"}},"msg":"success"}
```

**IP宿主信息**

返回字段为行业、商圈、运营商、所属机构。示例：IPv4 `223.104.56.11` 对应行业 酒店宾馆、运营商 移动、商圈 兰州绿色市场、所属机构 中国移动。

### 1.2 交付与接入

- 交付形式：本地数据文件 + 多语言查询示例。`offline/ipv4/` 提供 c#、c++、golang、java、lua、node、php、python 八种语言，`offline/ipv6/` 提供 c#、c++、golang、java、lua、python、rust 七种。
- 数据文件名按示例中的默认值：IPv4 侧为 `ipdatacloud.dat`、`ipdatacloud_city.dat`、`ipdatacloud_idc.dat`、`ipv4.dat`、`ipdatacloud_scenes_mob.dat`，IPv6 侧为 `ipv6_city.dat`、`ipv6_district.dat`，实际文件名以授权发放的数据文件为准。加载写法有 `LoadFile`（golang / c++）、`Paths.get(...)` 与 `mmap` / `Files.readAllBytes`（java）、`loadFile(filepath)` 与 `fs.readFileSync`（node）、`$this->loadFile()`（php）、`mmap.mmap(...)` 与 `struct.unpack('<L', ...)`（python）、`ip.LoadFile(...)`（lua）、`FileStream`（c#）、`fs::read(...)`（rust）。
- 获取方式：通过[官网](https://www.ipdatacloud.com/?utm-source=github&utm-keyword=?5744)商业授权获取，本仓库不提供数据文件本身，也不提供绕过授权的获取方式。平台按日更、周更、月更与定制更新持续发布数据文件，变更记录见仓库 `CHANGELOG.md`。
- 首次接入：拿到数据文件，选择对应语言与版本的示例，配置数据文件路径并加载（通常在进程启动时做一次并复用），查询一个 IP 并打印结果。接入步骤见 `docs/README.md`。

### 1.3 使用规则

- 数据文件按商业授权提供，仅限授权范围内使用，不得随示例代码公开发布、转售或再分发。
- 更新机制：平台按日更、周更、月更或定制更新发布新版本，变更记录见仓库 `CHANGELOG.md`，由使用方按需更新本地文件，频率按授权方案确定。
- 数据许可与代码许可的边界写在仓库根目录 [LICENSE.md](LICENSE.md)，两者分开适用，依据《网站用户服务协议》。
- 业务需要实时动态数据或在线增值能力时，应采用在线接口形态。

---

## 二、能力口径

- 覆盖范围：数据覆盖全量 IPv4 与 IPv6，全球覆盖率 99.98%。
- 精度上，IP 归属地是网络注册与路由层面的推断结果，不等于设备物理位置；街道级等更细粒度能力按方案开放，不应理解为百分之百精确。不同平台的归属地结果可能因数据源与更新时点不同而出现差异。
- 数据来源与更新：产品数据为 IP数据云 自有数据，每日更新，日处理 1,374G+ 数据；离线库新版本按授权方案确定的频率发布。
- 数据边界上，代码与数据分别适用不同许可，接口返回或离线库中的数据不等于可自由再分发。
- 数据与隐私上，客户名称、订单、真实业务日志一律不进仓库、不进 Issue、不进截图。

---

## 三、相关资源与咨询

- 查看方案与开通见[IP数据云 官网](https://www.ipdatacloud.com/?utm-source=github&utm-keyword=?5744)
- 文档中心 `https://www.ipdatacloud.com/doc/`，六个产品接入文档路径 `/doc/ipguishudi/`、`/doc/iphuaxiang/`、`/doc/changjing/`、`/doc/zhenren/`、`/doc/daili/`、`/doc/suzhu/`，离线库接入文档指向 `https://gitee.com/ipdatacloud_admin/ipdatacloud`
- 方案咨询、商务对接与数据纠错，官方微信（企业微信）**19352828106**，客服电话 4006561191
- 安全问题通过官方微信（企业微信）**19352828106** 私下报告，注明「安全报告」，由安全负责人直接接收
- 常见问题在 `docs/faq.md`

## 四、本地查询与数据文件

### 接入条件

1. 通过官网商业授权取得离线数据文件。数据以本地文件交付，本仓库不附带数据文件。
2. 将数据文件置于示例程序可读取的路径。

---

### 四步跑通

#### 第 1 步 · 通过官网商业授权获取数据文件

通过[官网](https://www.ipdatacloud.com/?utm-source=github&utm-keyword=?5744)完成商业授权，按授权拿到数据文件。

- 数据文件按授权范围使用，不得随示例代码公开发布、上传公共仓库或转售，边界见 [LICENSE.md](LICENSE.md)。
- 代码许可和数据许可分开适用，都写在 [LICENSE.md](LICENSE.md)。示例代码保留所有权利，数据的再分发仍受约束。
- 产品数据是 IP数据云 自有数据，无第三方依赖。

#### 第 2 步 · 选择对应语言 / 版本的查询示例

离线示例按 IPv4 / IPv6 两个版本组织，每个版本下再按语言分子目录，选择与数据文件版本一致的示例。

- 版本目录：`offline/ipv4/`、`offline/ipv6/`。
- `ipv4/` 提供 c#、c++、golang、java、lua、node、php、python 八种语言，`ipv6/` 提供 c#、c++、golang、java、lua、python、rust 七种。

#### 第 3 步 · 加载数据文件

各语言的加载实现如下。

示例中出现的默认文件名为：IPv4 侧 `ipdatacloud.dat`（golang、node）、`ipdatacloud_city.dat`（python）、`ipdatacloud_idc.dat`（lua）、`ipv4.dat`（php）、`ipdatacloud_scenes_mob.dat`（c#）、`ipv4_city.dat`（c++ 注释中的取值）；IPv6 侧 `ipv6_city.dat`（c#、lua、python）、`ipv6_district.dat`（golang 日志文案、rust）。授权发放的数据文件名为准，示例中的路径按实际文件调整。更新频率按授权方案选择日更、周更、月更或定制更新，平台按所选节奏发布新版本，变更记录见仓库 `CHANGELOG.md`。

各语言加载实现：

| 语言 | 加载写法 |
| --- | --- |
| c# | `FileStream` 配 `File.ReadAllBytes` |
| c++ | `fopen(file_path, "rb")` |
| golang | `LoadFile(file)` / `LoadFileV6(file)` 配 `ioutil.ReadFile` |
| java | `Paths.get(...)` 配合 `Files.readAllBytes` 或 `mmap` 内存映射 |
| lua | `ipdata.LoadFile(path)` |
| node | `loadFile(filepath)` / `fs.readFileSync` |
| php | `$this->loadFile()` |
| python | `mmap.mmap(...)` 配合 `struct.unpack('

路径用相对路径或配置项注入，别硬编码成本机绝对路径后提交。加载通常在进程启动时做一次并复用，别每次查询都重新读盘。

#### 第 4 步 · 查询一个 IP 并打印结果

数据文件加载至内存后，向示例查询入口传入 IP 字符串，解析并输出网络属性结果。IPv4 与 IPv6 分别使用对应版本的数据文件与示例。

以 IP `112.250.91.9` 为例，查询返回中国山东泰安，经纬度 `36.194968, 117.129063`。离线库按授权层级覆盖国家、省、市、区县、街道、经纬度、运营商、时区与邮编等维度，定位精度可支持至街道级，字段范围由授权数据文件的覆盖层级决定。

IP 归属地为网络注册与路由层面的推断结果，不等于设备物理位置。解析时对可选字段做兜底，避免单字段缺失导致整条解析失败。

---

### 适配版本与运行环境

| 项目 | 说明 |
| --- | --- |
| 数据形态 | 本地数据文件 + 多语言查询示例 |
| 支持地址 | IPv4 / IPv6 分别对应 `offline/ipv4/`、`offline/ipv6/` |
| ipv4 语言 | c#、c++、golang、java、lua、node、php、python 共 8 种 |
| ipv6 语言 | c#、c++、golang、java、lua、python、rust 共 7 种 |
| 数据文件 | 示例默认值为 `ipdatacloud.dat`、`ipdatacloud_city.dat`、`ipdatacloud_idc.dat`、`ipv4.dat`、`ipv6_city.dat`、`ipv6_district.dat` 等，实际文件名以授权发放为准 |
| 加载方式 | 各语言示例里用 `LoadFile`、`loadFile`、`Paths.get` 配合 `mmap`、`ip.LoadFile` 等，进程启动时加载一次并复用 |
| 运行环境 | 内网、离线、批量、低延迟、隐私敏感环境 |
| 数据文件与更新 | 按授权层级交付 IPv4 / IPv6 数据文件，更新频率可选日更、周更、月更或定制更新，变更记录见 `CHANGELOG.md` |

---

### 错误排查

| 现象 | 常见原因 | 处理 |
| --- | --- | --- |
| 数据文件加载失败 | 路径错误、权限不足、文件未就位 | 核对配置路径和文件权限，确认文件位于该路径 |
| 结果异常 / 字段缺失 | 数据文件版本和示例不匹配 | 核对版本，必要时换平台发布的新文件，变更记录看仓库 `CHANGELOG.md` |
| 查询结果为空 | IP 格式不合法或不在覆盖范围内 | 校验 IP 字符串，并确认该 IP 是否在数据文件覆盖范围内 |
| 内存占用偏高 | 每次查询重复加载文件 | 改为进程启动时加载一次并复用 |
| 并发下结果异常 | 加载对象没按示例要求复用 / 共享 | 按示例实现确认线程安全和使用方式 |
| 想要实时数据 | 形态选错 | 采用在线接口形态 |

提交问题须脱敏，不得包含客户名称、订单、真实业务日志或可识别数据；提交使用仓库 Issue 模板，安全问题按 [LICENSE.md](LICENSE.md) 私下报告。

---

### 数据文件与更新

- 数据文件按商业授权随授权交付，本仓库不附带。
- 更新由平台维护并发布，变更记录看仓库 `CHANGELOG.md`，使用方按自身节奏更新本地文件，更新频率按授权方案选择日更、周更、月更或定制更新。
- 代码许可和数据许可分开适用，都写在 [LICENSE.md](LICENSE.md)。数据的再分发受该文件约束，数据文件不得随示例公开发布。
- 产品数据是 IP数据云 自有数据，无第三方依赖。
- 更换文件后在预发环境验证核心查询链路。

---

### 跑通之后

- 常见问题看 `docs/faq.md`。
- 需要在线接口、完整字段、威胁情报或私有化，通过官方微信（企业微信） **19352828106** 咨询。
- 数据授权范围与再分发咨询同样走官方微信（企业微信） **19352828106**。

---

### 收尾

验证完成后清理本地临时数据与配置。

- 清理临时路径配置与样例输出，确认数据文件未进入版本库或公开目录。
- 检查截图与日志，避免残留可识别业务上下文。
- 不得将数据文件、内部路径或客户数据写入 README、Issue 或对外材料。
