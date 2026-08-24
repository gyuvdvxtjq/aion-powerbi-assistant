# 可复用经验

只记录已复现并验证的事实。格式：日期 / 触发条件 / 现象 / 原因 / 修复 / 验证。

## 2026-08-08 / PBIR 与 Desktop 打开

- 触发：用 pbi-cli 生成多页 PBIR 后直接打开 Desktop。
- 现象：CLI `validate --full` 通过，但 Desktop 可能提示报表无法加载或视觉对象为空。
- 原因：CLI 校验的是 JSON 结构，不会执行 Desktop 数据刷新和视觉查询；旧报表还可能残留不兼容视觉定义。
- 修复：先用最小一页一卡验证，再逐批加入页面和视觉；每批关闭并重新打开 Desktop。
- 验证：最小卡片刷新后显示销售额，多页成品逐页截图通过。

## 2026-08-08 / pbi-cli 普通列绑定

- 触发：`pbi visual bind --field` 绑定 slicer，或 `--value` 绑定 table 的普通列。
- 现象：Desktop 显示“修复此问题”或视觉对象被静默移除。
- 原因：`pbi-cli-tool` 3.11.1 的角色推断把 `Values` 角色统一视为度量值，因此 slicer/table 的普通列也会写成 `Measure`。该逻辑在 2026-08-09 的 master 源码中仍存在。
- 修复：检查 `visual.json`，把普通字段投影改成 `Column`，度量值保留 `Measure`；重开 Desktop。
- 验证：Year、Region、Category、Segment slicer 与 ProductName/Brand 表格正常显示。

## 2026-08-08 / 刷新才有数据

- 触发：PBIP 首次打开且模型尚未刷新。
- 现象：卡片显示“空白”，DAX 查询返回空值。
- 原因：Desktop 尚未执行 Power Query 导入。
- 修复：点击主页“刷新”，等待完成后再查 DAX 或判断视觉结果。
- 验证：刷新后 5,411 条销售明细、1,800 个订单、销售额 26,238,655。

## 2026-08-08 / pbi-cli Decimal 输出

- 触发：`pbi dax execute` 返回 Decimal 度量值。
- 现象：客户端可能报 `float() argument ... Decimal`，即使 DAX 引擎执行成功。
- 修复：验证查询对金额度量使用 `INT([Measure])`，再比较整数结果。
- 验证：销售额、毛利、退货额和目标均能稳定返回。

## 2026-08-08 / Excel 刷新闭环

- 触发：修改一条销售明细的 UnitPrice 后刷新。
- 现象：指标是否变化容易被“只看命令退出码”误判。
- 修复：先备份 Excel，记录预期增量，实际点击 Desktop 刷新，用 DAX 核对，再恢复原值并再次刷新。
- 验证：单价增加 100、数量 3 时销售额增加 300；恢复后回到原值。

## 2026-08-09 / 安装版本显示错误

- 触发：同时运行 `pbi --version` 与 `pip show pbi-cli-tool`。
- 现象：CLI 显示 3.10.10，而 Python 包元数据显示已安装最新 3.11.1。
- 原因：3.11.1 包内 `pbi_cli/__init__.py` 的 `__version__` 仍硬编码为 3.10.10；GitHub issue #18 已公开确认该问题。
- 修复：用 `python -m pip show pbi-cli-tool` 或 `importlib.metadata.version('pbi-cli-tool')` 判断实际安装版本，不以 `pbi --version` 为准。
- 验证：PyPI 可用最新版为 3.11.1，本机发行包元数据也是 3.11.1。

## 2026-08-09 / TMDL 根层注释导致导入失败

- 触发：在 `model.tmdl` 的模型属性区加入未缩进的 `//` 中文说明注释。
- 现象：`pbi database import-tmdl` 报 `TMDL Format Error: Invalid indentation`，定位到注释行。
- 原因：本机 TMDL 解析器不接受该位置的注释行，报错表象为缩进错误。
- 修复：不要在 TMDL 对象属性区插入这类说明注释；将说明放入项目 Markdown。
- 验证：移除注释后，TMDL 成功导入 Desktop 引擎。

## 2026-08-09 / PBIR visuals 目录不能存放 .bak 视觉对象目录

- 触发：`definition/pages/<page>/visuals/` 下保留仅含 `visual.json.bak` 的旧视觉对象目录。
- 现象：`pbi report validate --full` 报该视觉对象目录缺少 `visual.json`。
- 原因：验证器把 `visuals` 的每个一级子目录都当成一个有效视觉对象。
- 修复：将旧视觉对象目录移到报告 `visuals` 目录之外的项目存档位置。
- 验证：移动后 PBIR 全量验证为 `valid: True`。

## 2026-08-09 / 切片器默认下拉

- 触发：用户要求所有切片器默认使用下拉模式。
- 现象：pbi-cli 创建的标准 slicer 默认显示为展开列表，且没有专门的 dropdown 参数。
- 原因：生成的 `visual.json` 缺少 slicer 的 `objects.data.mode` 配置。
- 修复：写入 `visual.objects.data[0].properties.mode.expr.Literal.Value = "'Dropdown'"`；除非用户明确要求列表或磁贴，否则新切片器统一应用。
- 验证：PBIR 2.7.0 模板和公开示例均使用该属性结构，修改后需重开 Desktop 目检。

## 2026-08-11 / relationship 的 cardinality TMDL 属性

- 触发：在本机 Power BI Desktop 2.156.951.0 的 `relationships.tmdl` 中为关系加入 `cardinality: manyToOne`。
- 现象：Desktop 打开 PBIP 时无法加载语义模型；`pbi database import-tmdl` 报 `UnknownKeyword`，说明该属性在当前上下文不受支持。
- 原因：本机 TMDL 解析器不接受 relationship 对象的 `cardinality` 属性。
- 修复：删除该属性，保留 `fromColumn` 与 `toColumn` 的关系定义。
- 验证：移除后 TMDL 导入成功，Desktop 正常打开并列出全部模型表。

## 2026-08-11 / 数值条形图坐标轴上限

- 触发：PBIR 为数值条形图写死 `valueAxis.end`，实际指标可超过该上限。
- 现象：所有超过上限的柱条被截为同样长度，图表无法比较。
- 原因：固定坐标轴上限不随刷新后的数据范围变化。
- 修复：删除 `end` 属性，保留从 0 开始并让 Power BI 自动计算上限。
- 验证：刷新后柱条按实际数值显示不同长度。

## 2026-08-12 / TMDL 计算分区 source 缩进

- 触发：手工修改计算表的 `partition` 后，将 `source =` 写成与 `partition` 同级缩进。
- 现象：Power BI Desktop 打开 PBIP 时提示 `UnknownKeyword`，说明 `source` 既不是当前对象的属性也不是对象。
- 原因：`source` 必须缩进在 `partition` 对象内；缩进层级错误会被解析为表级关键字。
- 修复：保持 `partition` 一层缩进、`mode` 和 `source` 两层缩进；重新打开 Desktop 验证。
- 验证：修正缩进后，Desktop 正常加载计算表并可执行 DAX 查询。

## 2026-08-12 / 计算表换源后的列别名

- 触发：计算表原本输出 `Date` 列，改为 `DISTINCT(另一表[Order Date])` 后仍沿用旧列名供度量值和 PBIR 视觉对象引用。
- 现象：刷新后 DAX 报找不到 `Date` 列，日期切片器及依赖度量无法响应。
- 原因：`DISTINCT(表[列])` 保留源列名；计算表源表达式改变后，返回列的名称也随之改变。
- 修复：使用 `SELECTCOLUMNS(..., "Date", 表[Order Date])` 显式保持输出列名，并重新加载模型。
- 验证：日期切片器选定日期后，依赖卡片在 Desktop 中更新为对应数值。

## 2026-08-12 / 将 PBIX 的报表层整合进 PBIP

- 触发：用户在 `.pbix` 中手工调整视觉对象，但需保留 PBIP/TMDL 中已修正的语义模型和业务口径。
- 现象：若把 PBIX 作为整体替换或导入，可能连同旧 DataModel 一起覆盖 PBIP 的模型层；仅用 CLI 的 `report convert` 也不能将 `.pbix` 转为 PBIP。
- 原因：PBIX 是 ZIP 容器，报表定义位于 `Report/definition/`，模型数据位于独立的 `DataModel` 条目；两者可分别处理。
- 修复：从 PBIX 只提取 `Report/definition/`（以及需要的 `Report/StaticResources/`）覆盖 PBIP 的 `.Report` 目录；保留 `.Report/definition.pbir` 数据集引用、`.pbi` 本机状态和整个 `.SemanticModel` 目录不变。
- 验证：执行 `pbi report --path <Report目录> validate --full`；关闭原 PBIX 后打开 PBIP、刷新并逐页目检；用 DAX 复核关键指标，确认界面来自 PBIX 而数值来自保留的 TMDL 模型。

## 2026-08-13 / File.Contents 双路径回退的 try 边界

- 触发：为了让同一 PBIP/PBIX 在开发机和客户机刷新，写成 `try File.Contents(客户路径) otherwise File.Contents(开发路径)`，再把结果传给 `Excel.Workbook`。
- 现象：客户路径在开发机不存在时，刷新仍报告客户路径 `File or Folder: 未能找到路径`，没有使用开发路径。
- 原因：`File.Contents` 返回的二进制会延迟读取；路径错误可能在后续 `Excel.Workbook` 枚举工作簿内容时才发生，此时执行已离开原来的 `try` 范围。
- 修复：让 `try` 包住会强制读取文件的完整表达式：`try Excel.Workbook(File.Contents(客户路径), null, true) otherwise Excel.Workbook(File.Contents(开发路径), null, true)`。所有引用同一文件的分区都要一致修改。
- 验证：确保客户路径在开发机不存在、开发路径存在；完全关闭旧 Desktop 窗口后重新打开 PBIP并刷新，三个导入分区均应成功；再在客户机验证客户路径优先命中。

## 2026-08-13 / 已打开 PBIP 不会热加载磁盘 TMDL

- 触发：PBIP 已在 Power BI Desktop 中打开时，外部修改 `.SemanticModel/definition/*.tmdl` 后直接在原窗口点击刷新。
- 现象：刷新继续执行修改前的 M 查询和数据源路径，看起来像磁盘上的修复没有生效；同时打开多个同名 `PBIDesktop` 进程时更容易误测旧窗口。
- 原因：Desktop 打开 PBIP时已把语义模型加载到内存，外部 TMDL 修改不会自动替换当前内存模型；旧窗口保存还可能覆盖磁盘新定义。
- 修复：先确认磁盘 TMDL 已修改并通过文本检查；关闭所有对应 PBIP 的旧窗口，不用旧窗口保存覆盖，再从磁盘重新打开 `.pbip`。
- 验证：重开后在 Power Query 或刷新错误详情中确认执行的是新路径/新表达式；刷新成功后再另存 PBIX，并用 Git 状态确认没有被旧窗口回写。

