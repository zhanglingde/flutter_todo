# Spec: Task CRUD

任务增删改查核心功能规格。

## ADDED Requirements

### Requirement: Create Task

用户 SHALL 能够创建新任务。

#### Scenario: Create task with title only
- **WHEN** 用户输入任务标题并确认
- **THEN** 系统创建新任务并保存到数据库
- **AND** 新任务默认属于当前选中的文件夹（如无选中则放入收件箱）

#### Scenario: Create task with title and note
- **WHEN** 用户输入任务标题和备注并确认
- **THEN** 系统创建包含标题和备注的新任务

#### Scenario: Title is required
- **WHEN** 用户未输入标题尝试创建任务
- **THEN** 系统阻止创建并提示标题必填

### Requirement: View Task List

用户 SHALL 能够查看任务列表。

#### Scenario: View all tasks
- **WHEN** 用户打开应用
- **THEN** 系统显示所有任务列表
- **AND** 任务按创建时间倒序排列

#### Scenario: View tasks by folder
- **WHEN** 用户选择某个文件夹
- **THEN** 系统仅显示该文件夹下的任务

#### Scenario: Empty state
- **WHEN** 当前文件夹无任务
- **THEN** 系统显示空状态提示

### Requirement: Edit Task

用户 SHALL 能够编辑已有任务。

#### Scenario: Edit task title
- **WHEN** 用户修改任务标题并保存
- **THEN** 系统更新任务标题
- **AND** 更新任务的 updated_at 时间戳

#### Scenario: Edit task note
- **WHEN** 用户修改任务备注并保存
- **THEN** 系统更新任务备注

#### Scenario: Move task to folder
- **WHEN** 用户更改任务所属文件夹
- **THEN** 系统更新任务的 folder_id

### Requirement: Delete Task

用户 SHALL 能够删除任务。

#### Scenario: Delete task
- **WHEN** 用户删除任务
- **THEN** 系统从数据库中移除该任务
- **AND** 任务从列表中消失

#### Scenario: No confirmation required
- **WHEN** 用户删除单个任务
- **THEN** 系统直接删除，无需确认对话框
