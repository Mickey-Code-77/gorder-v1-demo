package config

// https://pkg.go.dev/github.com/spf13/viper

import "github.com/spf13/viper"

func NewViperConfig() error {
	// 设置配置文件名称（不带扩展名）
	viper.SetConfigName("global")
	// 设置配置文件类型（如 yaml、json、toml 等）
	viper.SetConfigType("yaml")
	// 添加配置文件搜索路径（可添加多个，viper 会依次查找）
	viper.AddConfigPath("../common/config")
	// 启用环境变量映射
	viper.AutomaticEnv()
	// 读取配置文件内容的核心方法，其返回值为 error 类型
	// 读取成功后，可通过 viper.GetXXX() 系列方法（如 GetString()、GetInt()）获取配置值。
	return viper.ReadInConfig()

}
