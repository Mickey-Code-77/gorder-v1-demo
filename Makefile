# 1. 声明 "gen" 是一个伪目标（Phony Target）
# 作用：告诉 Make 工具，"gen" 不是一个实际的文件，而是一个命令集合，
# 即使当前目录下存在名为 "gen" 的文件，执行 `make gen` 时仍会执行对应的命令
.PHONY: gen

# 2. 定义 "gen" 目标及其依赖
# 作用："gen" 目标依赖于 "genproto" 和 "genopenapi" 两个目标，
# 执行 `make gen` 时，会先执行依赖的两个目标，再完成 "gen" 自身（这里无额外命令）
gen: genproto genopenapi


# 3. 声明 "genproto" 是一个伪目标
# 作用：同第1行，确保 "genproto" 作为命令集合执行，不受同名文件影响
.PHONY: genproto

# 4. 定义 "genproto" 目标的执行命令
# 作用：执行脚本文件 ./scripts/genproto.sh（生成 Protobuf 相关代码），
# 命令前的 "@" 表示隐藏命令本身的输出，只显示脚本执行的结果（减少冗余输出）
genproto:
	@./scripts/genproto.sh


# 5. 声明 "genopenapi" 是一个伪目标
# 作用：同第1、3行，确保 "genopenapi" 作为命令集合执行
.PHONY: genopenapi

# 6. 定义 "genopenapi" 目标的执行命令（已修正路径错误）
# 作用：执行脚本文件 ./scripts/genopenapi.sh（生成 OpenAPI 相关代码），
# "@" 同样用于隐藏命令本身的输出，只显示脚本执行结果
genopenapi:
	@./scripts/genopenapi.sh