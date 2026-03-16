# Spec: Task Completion

任务完成状态管理功能规格。

## ADDED Requirements

### Requirement: Toggle Completion Status

用户 SHALL 能够切换任务的完成状态。

#### Scenario: Mark task as completed
- **WHEN** 用户点击未完成任务的完成按钮
- **THEN** 系统将任务标记为已完成
- **AND** 任务显示划线效果
- **AND** 任务标题变淡

#### Scenario: Mark task as uncompleted
- **WHEN** 用户点击已完成任务的完成按钮
- **THEN** 系统将任务标记为未完成
- **AND** 任务恢复正常显示样式

#### Scenario: Visual feedback
- **WHEN** 任务状态改变
- **THEN** 系统提供流畅的动画过渡效果

### Requirement: Completion State Persistence

任务完成状态 SHALL 持久化存储。

#### Scenario: Persist completion state
- **WHEN** 用户标记任务完成状态后关闭应用
- **THEN** 重新打开应用时任务保持之前的完成状态

### Requirement: Completed Task Display

系统 SHALL 区分已完成和未完成任务的显示。

#### Scenario: Completed task styling
- **WHEN** 任务处于已完成状态
- **THEN** 任务标题显示删除线
- **AND** 任务标题颜色变淡

#### Scenario: Sort by completion
- **WHEN** 显示任务列表
- **THEN** 未完成任务显示在已完成任务之前（可选排序方式）
