# IP数据云 离线 IP 库

> 本地数据文件 · 本地查询 · 数据本地化
> 由江苏舍恩伯格信息科技有限公司维护

## 概述

IP数据云 离线 IP 库以本地数据文件交付，加载后在本地完成查询。本仓库 `ipdatacloud-offline` 为离线形态官方接入仓库，提供数据文件获取说明与多语言查询示例。

## 交付形态与数据能力

IP数据云 由**江苏舍恩伯格信息科技有限公司**运营，产品数据为平台自有数据。数据覆盖全量 IPv4 与 IPv6，全球覆盖率 99.98%，日处理 1,374G+ 数据并每日更新。

离线 IP 库以本地数据文件交付，按授权层级提供国家、省、市、区县、街道级位置及经纬度、行政区码、运营商、时区、邮编等字段。IPv4 与 IPv6 分别交付对应版本的数据文件，字段范围随所选授权层级变化。


| 项目     | 规格                                       |
| -------- | ------------------------------------------ |
| 交付格式 | DCDB、CSV、TXT、定制格式；支持私有化部署   |
| 地址类型 | IPv4 / IPv6 分别交付对应版本的数据文件     |
| 更新频率 | 日更、周更、月更、定制更新                 |
| 语言     | 中文、英文、定制语言                       |
| 授权     | 按商业授权获取，仓库提供查询示例与使用说明 |

字段覆盖深度、数据文件范围与更新服务由授权层级决定。完整字段表见 `docs/README.md`，离线库接入文档见 `https://gitee.com/ipdatacloud_admin/ipdatacloud`。

本仓库为离线形态官方接入仓库，提供查询示例与使用说明，离线数据文件按商业授权获取。

## 适用场景

离线库适用于数据不出域、内网调用、批量离线处理与低延迟本地查询，可直接嵌入自有系统。按部署目标归为三类：

- 内网与安全域：查询在本地完成，数据不出本地环境。
- 大批量处理：历史日志补全、离线特征计算、数据仓库维度关联。
- 嵌入式与边缘：数据文件预加载至进程内存，支撑高频查询。

字段范围按授权层级覆盖，IPv4 与 IPv6 数据文件分别交付，见[套餐与升级](#套餐与升级)。

## 产品能力

离线库加载本地数据文件完成查询，查询过程数据不出本地。IPv4 与 IPv6 分别提供对应版本的数据文件与示例。

IP归属地 字段定义如下。


| 字段              | 含义           |
| ----------------- | -------------- |
| `continent`       | 所属七大洲     |
| `country`         | 国家           |
| `country_code`    | 国家英文简写   |
| `province`        | 省份           |
| `city`            | 城市           |
| `district`        | 区县           |
| `street`          | 街道           |
| `longitude`       | 经度           |
| `latitude`        | 纬度           |
| `area_code`       | 行政区码       |
| `isp`             | 运营商         |
| `time_zone`       | 时区           |
| `elevation`       | 海拔           |
| `weather_station` | 气象站         |
| `zip_code`        | 邮编           |
| `city_code`       | 城市代码       |
| `ip`              | 查询的 IP 地址 |

`multi_street` 里有 `lng` 经度、`lat` 纬度、`province` 省份、`city` 城市、`district` 区县、`street` 街道、`zip_code` 邮编、`radius` 范围半径。IPv6 字段与 IPv4 基本一致，少了 `street` 与 `multi_street`，其余相同。

一次查询返回示例如下，字段含义对照上表。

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

完整字段表、取值与返回示例见 `docs/README.md`。字段按授权层级覆盖国家、省、市、区县、街道、经纬度、运营商、时区与邮编等维度，IPv4 与 IPv6 使用对应版本的数据文件；交付格式支持 DCDB、CSV、TXT 与定制格式，更新频率可选日更、周更、月更或定制更新。

## 使用步骤

离线库最小可跑通的链路是四步。

1. 通过[官网](https://www.ipdatacloud.com/?utm-source=github\&utm-keyword=?5744)商业授权获取数据文件，离线形态不调用在线接口，数据以本地文件形式交付，本仓库不提供数据文件本身，也不提供绕过授权的获取方式。
2. 选择对应语言与版本的查询示例。离线示例按 IPv4 与 IPv6 两个版本组织，版本下再按语言分子目录，须选择与数据文件版本一致的示例。
3. 在示例里配置数据文件路径并加载，通常在进程启动时做一次并复用。golang 用 `LoadFile("conf/ipdatacloud.dat")`，node 用 `loadFile(filepath)` 或 `fs.readFileSync`，python 用 `mmap.mmap(...)` 与 `struct.unpack('<L', ...)`。
4. 调用查询，打印该 IP 的归属地、运营商、ASN 与网络类型等结果。

数据文件按授权发放，平台按所选更新频率持续发布新版本，变更记录见仓库 `CHANGELOG.md`。完整多语言示例与接入细节见 `docs/README.md`。

## 数据文件与更新

- 数据文件通过[官网](https://www.ipdatacloud.com/?utm-source=github\&utm-keyword=?5744)商业授权获取，离线库接入文档见 `https://gitee.com/ipdatacloud_admin/ipdatacloud`
- 数据文件名包括 `ipdatacloud.dat`、`ipdatacloud_city.dat`、`ipdatacloud_idc.dat`、`ipdatacloud_city_v6_1.1.2.dat`，按授权取得的数据文件选择对应示例
- 交付格式支持 DCDB、CSV、TXT 与定制格式，可私有化部署；更新频率按日更、周更、月更或定制更新
- 新版本由 IP数据云 维护并发布，变更见 [CHANGELOG.md](CHANGELOG.md)，由使用方按需更新本地文件
- 再分发边界见 [LICENSE.md](LICENSE.md)，依据《网站用户服务协议》二、3.1 与七、1。

## 许可证与边界

- 代码许可见 [LICENSE.md](LICENSE.md)，示例代码保留所有权利，允许用于本地查询 IP数据云 离线库。
- 数据许可见 [LICENSE.md](LICENSE.md)，离线库数据文件不可再分发或转售。
- 代码许可与数据许可分开适用，依据《网站用户服务协议》二、3.1 与七、1。
- 产品数据为 IP数据云 自有数据，无第三方依赖。
- 安全问题通过官方微信（企业微信）**19352828106** 私下报告，注明「安全报告」，由安全负责人直接接收；不得公开客户数据。

## 套餐与升级

离线数据文件按商业授权提供，授权层级决定字段覆盖深度、IPv4 / IPv6 数据文件范围与更新服务，交付格式可选 CSV、TXT 或定制格式，并支持私有化部署。以下情形建议升级授权或调整部署形态：

- 字段不够，业务需要更完整的字段维度、更高精度定位，或威胁情报与 IP 风险画像
- 合规与部署要求，数据不出域、内网调用、大批量处理或定制化交付，需要私有化方案

升级与选型路径通常是，明确需求（缺实时数据、缺字段、缺部署形态），通过官网查看当前方案或「联系我们」选型，按选定方案开通并获取数据文件或切换为在线授权。

可通过以下方式咨询适合的方案。

- 官方微信（企业微信）**19352828106**
- 客服电话 4006561191
- 技术问题通过 [Issue 模板](.github/ISSUE_TEMPLATE/) 提交，请勿公开客户数据
- 官方二维码见下图

![IP数据云官方企业微信](docs/assets/ipdatacloud-wechat-qr.jpg)

## 免费测试

先用免 Key 查询页核对单个 IP 的归属地字段，再对照本地评估数据文件的查询结果，确认字段覆盖与定位精度是否满足业务需要。查询页仓库 `ipdatacloud-ip-query` 以 GET 查询字符串调用免 API Key 的接口，无需注册或申请额度。需要更完整的商用字段、更高定位精度与授权版本时，在[官网](https://www.ipdatacloud.com/?utm-source=github\&utm-keyword=?5744)查看对应方案，按商业授权取得评估数据文件；企业客户可联系客服申请评估数据文件免费测试，客服电话 4006561191。

- 在线查询页 `ipdatacloud-ip-query` 以 GET 查询字符串调用 `https://app.ipdatacloud.com/v2/githup_query`，参数 `ip` 与 `source`（本渠道固定 `githup`），免 API Key；响应为 `code` / `msg` / `data`，`code` 为 `0` 成功、非 `0` 失败，`data` 含 19 项字符串字段。
- `data` 中的空字符串为对应精度字段的套餐占位值，接口 `code` 仍为 0，属正常响应，不代表接口返回错误；区县、街道等细分字段按套餐覆盖范围提供，如需完整字段与更高定位精度可在官网升级套餐。
- 接口为 HTTPS 地址，浏览器内使用 GET（CORS 简单请求），页面与脚本均可直接调用。
- 查询页仓库的 README 列出完整字段表、cURL / JavaScript / Python 三种调用示例与错误态说明；页面可直接托管在 GitHub Pages，地址 `https://github.com/ipdatacloud/ipdatacloud-ip-query`。
- 评估数据文件按授权发放，IPv4 与 IPv6 分别对应各自版本；`offline/` 下的各语言示例与 `docs/README.md` 给出加载、查询与字段解析写法。
- 在线接口的六类产品字段、城市 / 区县 / 街道三级定位与配额分档，由 `ipdatacloud-api` 仓库 README 与产品能力总览列出。
- 免 Key 查询返回的结果同样受 `LICENSE.md` 数据授权约束，不得批量导出转售或用于对外供数。
- 需要更多商用字段与授权版本时，在 [IP数据云 官网](https://www.ipdatacloud.com/?utm-source=github\&utm-keyword=?5744) 按产品、IP 类型与定位精度选择方案

## 问题与反馈

- 常见问题见 [docs/faq.md](docs/faq.md)
- 提交 Issue 请用仓库 [Issue 模板](.github/ISSUE_TEMPLATE/)（bug / 使用 / 数据纠错）
- 禁止在 Issue 或截图公开客户数据
- 官网入口 [IP数据云 官网](https://www.ipdatacloud.com/?utm-source=github\&utm-keyword=?5744)
- 文档中心 `https://www.ipdatacloud.com/doc/`，离线库接入文档见 `https://gitee.com/ipdatacloud_admin/ipdatacloud`
- 字段表与版本说明见 `docs/README.md`
