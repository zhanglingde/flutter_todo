# Spec: Folder Management

文件夹/分类管理功能规格。

## ADDED Requirements

### Requirement: Create Folder

用户 SHALL 能够创建新文件夹。

#### Scenario: Create folder with name
- **WHEN** 用户输入文件夹名称并确认
- **THEN** 系统创建新文件夹并保存到数据库
- **AND** 文件夹出现在文件夹列表中

#### Scenario: Folder name is required
- **WHEN** 用户未输入名称尝试创建文件夹
- **THEN** 系统阻止创建并提示名称必填

#### Scenario: Default icon
- **WHEN** 用户创建文件夹时未选择图标
- **THEN** 系统使用默认文件夹图标

### Requirement: View Folder List

用户 SHALL 能够查看文件夹列表。

#### Scenario: View all folders
- **WHEN** 用户打开应用
- **THEN** 系统显示所有文件夹列表
- **AND** 每个文件夹显示任务数量

#### Scenario: Default inbox folder
- **WHEN** 用户首次打开应用
- **THEN** 系统自动创建"收件箱"文件夹
- **AND** 收件箱不可删除

### Requirement: Edit Folder

用户 SHALL 能够编辑已有文件夹。

#### Scenario: Edit folder name
- **WHEN** 用户修改文件夹名称并保存
- **THEN** 系统更新文件夹名称

#### Scenario: Edit folder icon
- **WHEN** 用户修改文件夹图标并保存
- **THEN** 系统更新文件夹图标

### Requirement: Delete Folder

用户 SHALL 能够删除文件夹。

#### Scenario: Delete folder with confirmation
- **WHEN** 用户删除文件夹
- **THEN** 系统显示确认对话框
- **AND** 确认后删除文件夹及其下所有任务

#### Scenario: Prevent inbox deletion
- **WHEN** 用户尝试删除收件箱
- **THEN** 系统阻止删除并提示收件箱不可删除

#### Scenario: Delete folder with tasks
- **WHEN** 用户确认删除包含任务的文件夹
- **THEN** 系统删除文件夹及其下所有任务

### Requirement: Filter Tasks by Folder

用户 SHALL 能够按文件夹筛选任务。

#### Scenario: Select folder to filter
- **WHEN** 用户点击某个文件夹
- **THEN** 系统仅显示该文件夹下的任务

#### Scenario: Show folder task count
- **WHEN** 显示文件夹列表
- **THEN** 每个文件夹旁显示其下任务数量
