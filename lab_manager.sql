/*
 Navicat Premium Dump SQL

 Source Server         : 远程腾讯云
 Source Server Type    : MySQL
 Source Server Version : 80042 (8.0.42)
 Source Host           : 110.40.228.212:3306
 Source Schema         : lab_manager_0417

 Target Server Type    : MySQL
 Target Server Version : 80042 (8.0.42)
 File Encoding         : 65001

 Date: 17/04/2026 19:22:40
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for dict_item
-- ----------------------------
DROP TABLE IF EXISTS `dict_item`;
CREATE TABLE `dict_item` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dict_type_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '关联的字典类型code',
  `item_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '字典项的键',
  `item_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '字典项的值',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '字典项的描述',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `item_key` (`item_key`) USING BTREE,
  KEY `dict_type_code` (`dict_type_code`) USING BTREE,
  CONSTRAINT `dict_item_ibfk_1` FOREIGN KEY (`dict_type_code`) REFERENCES `sys_dict` (`dict_type_code`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=281 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统字典项表';

-- ----------------------------
-- Records of dict_item
-- ----------------------------
BEGIN;
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (1, 'icon', 'user', 'el-icon-user', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (2, 'icon', 'house', 'el-icon-house', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (3, 'icon', 'menu', 'el-icon-menu', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (4, 'icon', 's-custom', 'el-icon-s-custom', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (5, 'icon', 's-grid', 'el-icon-s-grid', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (6, 'icon', 'document', 'el-icon-document', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (7, 'icon', 'coffee', 'el-icon-coffee', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (8, 'icon', 's-marketing', 'el-icon-s-marketing', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (9, 'icon', 'phone-outline', 'el-icon-phone-outline', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (10, 'icon', 'platform-eleme', 'el-icon-platform-eleme', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (11, 'icon', 'eleme', 'el-icon-eleme', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (12, 'icon', 'delete-solid', 'el-icon-delete-solid', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (13, 'icon', 'delete', 'el-icon-delete', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (14, 'icon', 's-tools', 'el-icon-s-tools', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (15, 'icon', 'setting', 'el-icon-setting', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (16, 'icon', 'user-solid', 'el-icon-user-solid', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (17, 'icon', 'phone', 'el-icon-phone', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (18, 'icon', 'more', 'el-icon-more', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (19, 'icon', 'more-outline', 'el-icon-more-outline', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (20, 'icon', 'star-on', 'el-icon-star-on', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (21, 'icon', 'star-off', 'el-icon-star-off', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (22, 'icon', 's-goods', 'el-icon-s-goods', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (23, 'icon', 'goods', 'el-icon-goods', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (24, 'icon', 'warning', 'el-icon-warning', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (25, 'icon', 'warning-outline', 'el-icon-warning-outline', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (26, 'icon', 'question', 'el-icon-question', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (27, 'icon', 'info', 'el-icon-info', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (28, 'icon', 'remove', 'el-icon-remove', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (29, 'icon', 'circle-plus', 'el-icon-circle-plus', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (30, 'icon', 'success', 'el-icon-success', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (31, 'icon', 'error', 'el-icon-error', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (32, 'icon', 'zoom-in', 'el-icon-zoom-in', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (33, 'icon', 'zoom-out', 'el-icon-zoom-out', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (34, 'icon', 'remove-outline', 'el-icon-remove-outline', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (35, 'icon', 'circle-plus-outline', 'el-icon-circle-plus-outline', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (36, 'icon', 'circle-check', 'el-icon-circle-check', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (37, 'icon', 'circle-close', 'el-icon-circle-close', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (38, 'icon', 's-help', 'el-icon-s-help', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (39, 'icon', 'help', 'el-icon-help', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (40, 'icon', 'minus', 'el-icon-minus', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (41, 'icon', 'plus', 'el-icon-plus', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (42, 'icon', 'check', 'el-icon-check', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (43, 'icon', 'close', 'el-icon-close', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (44, 'icon', 'picture', 'el-icon-picture', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (45, 'icon', 'picture-outline', 'el-icon-picture-outline', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (46, 'icon', 'picture-outline-round', 'el-icon-picture-outline-round', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (47, 'icon', 'upload', 'el-icon-upload', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (48, 'icon', 'upload2', 'el-icon-upload2', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (49, 'icon', 'download', 'el-icon-download', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (50, 'icon', 'camera-solid', 'el-icon-camera-solid', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (51, 'icon', 'camera', 'el-icon-camera', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (52, 'icon', 'video-camera-solid', 'el-icon-video-camera-solid', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (53, 'icon', 'video-camera', 'el-icon-video-camera', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (54, 'icon', 'message-solid', 'el-icon-message-solid', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (55, 'icon', 'bell', 'el-icon-bell', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (56, 'icon', 's-cooperation', 'el-icon-s-cooperation', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (57, 'icon', 's-order', 'el-icon-s-order', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (58, 'icon', 's-platform', 'el-icon-s-platform', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (59, 'icon', 's-fold', 'el-icon-s-fold', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (60, 'icon', 's-unfold', 'el-icon-s-unfold', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (61, 'icon', 's-operation', 'el-icon-s-operation', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (62, 'icon', 's-promotion', 'el-icon-s-promotion', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (63, 'icon', 's-home', 'el-icon-s-home', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (64, 'icon', 's-release', 'el-icon-s-release', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (65, 'icon', 's-ticket', 'el-icon-s-ticket', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (66, 'icon', 's-management', 'el-icon-s-management', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (67, 'icon', 's-open', 'el-icon-s-open', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (68, 'icon', 's-shop', 'el-icon-s-shop', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (69, 'icon', 's-flag', 'el-icon-s-flag', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (70, 'icon', 's-comment', 'el-icon-s-comment', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (71, 'icon', 's-finance', 'el-icon-s-finance', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (72, 'icon', 's-claim', 'el-icon-s-claim', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (73, 'icon', 's-opportunity', 'el-icon-s-opportunity', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (74, 'icon', 's-data', 'el-icon-s-data', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (75, 'icon', 's-check', 'el-icon-s-check', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (76, 'icon', 'share', 'el-icon-share', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (77, 'icon', 'd-caret', 'el-icon-d-caret', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (78, 'icon', 'caret-left', 'el-icon-caret-left', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (79, 'icon', 'caret-right', 'el-icon-caret-right', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (80, 'icon', 'caret-bottom', 'el-icon-caret-bottom', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (81, 'icon', 'caret-top', 'el-icon-caret-top', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (82, 'icon', 'bottom-left', 'el-icon-bottom-left', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (83, 'icon', 'bottom-right', 'el-icon-bottom-right', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (84, 'icon', 'back', 'el-icon-back', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (85, 'icon', 'right', 'el-icon-right', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (86, 'icon', 'bottom', 'el-icon-bottom', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (87, 'icon', 'top', 'el-icon-top', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (88, 'icon', 'top-left', 'el-icon-top-left', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (89, 'icon', 'top-right', 'el-icon-top-right', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (90, 'icon', 'arrow-left', 'el-icon-arrow-left', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (91, 'icon', 'arrow-right', 'el-icon-arrow-right', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (92, 'icon', 'arrow-down', 'el-icon-arrow-down', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (93, 'icon', 'arrow-up', 'el-icon-arrow-up', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (94, 'icon', 'd-arrow-left', 'el-icon-d-arrow-left', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (95, 'icon', 'd-arrow-right', 'el-icon-d-arrow-right', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (96, 'icon', 'video-pause', 'el-icon-video-pause', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (97, 'icon', 'video-play', 'el-icon-video-play', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (98, 'icon', 'refresh', 'el-icon-refresh', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (99, 'icon', 'refresh-right', 'el-icon-refresh-right', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (100, 'icon', 'refresh-left', 'el-icon-refresh-left', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (101, 'icon', 'finished', 'el-icon-finished', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (102, 'icon', 'sort', 'el-icon-sort', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (103, 'icon', 'sort-up', 'el-icon-sort-up', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (104, 'icon', 'sort-down', 'el-icon-sort-down', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (105, 'icon', 'rank', 'el-icon-rank', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (106, 'icon', 'loading', 'el-icon-loading', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (107, 'icon', 'view', 'el-icon-view', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (108, 'icon', 'c-scale-to-original', 'el-icon-c-scale-to-original', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (109, 'icon', 'date', 'el-icon-date', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (110, 'icon', 'edit', 'el-icon-edit', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (111, 'icon', 'edit-outline', 'el-icon-edit-outline', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (112, 'icon', 'folder', 'el-icon-folder', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (113, 'icon', 'folder-opened', 'el-icon-folder-opened', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (114, 'icon', 'folder-add', 'el-icon-folder-add', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (115, 'icon', 'folder-remove', 'el-icon-folder-remove', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (116, 'icon', 'folder-delete', 'el-icon-folder-delete', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (117, 'icon', 'folder-checked', 'el-icon-folder-checked', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (118, 'icon', 'tickets', 'el-icon-tickets', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (119, 'icon', 'document-remove', 'el-icon-document-remove', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (120, 'icon', 'document-delete', 'el-icon-document-delete', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (121, 'icon', 'document-copy', 'el-icon-document-copy', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (122, 'icon', 'document-checked', 'el-icon-document-checked', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (123, 'icon', 'document-add', 'el-icon-document-add', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (124, 'icon', 'printer', 'el-icon-printer', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (125, 'icon', 'paperclip', 'el-icon-paperclip', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (126, 'icon', 'takeaway-box', 'el-icon-takeaway-box', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (127, 'icon', 'search', 'el-icon-search', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (128, 'icon', 'monitor', 'el-icon-monitor', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (129, 'icon', 'attract', 'el-icon-attract', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (130, 'icon', 'mobile', 'el-icon-mobile', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (131, 'icon', 'scissors', 'el-icon-scissors', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (132, 'icon', 'umbrella', 'el-icon-umbrella', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (133, 'icon', 'headset', 'el-icon-headset', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (134, 'icon', 'brush', 'el-icon-brush', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (135, 'icon', 'mouse', 'el-icon-mouse', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (136, 'icon', 'coordinate', 'el-icon-coordinate', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (137, 'icon', 'magic-stick', 'el-icon-magic-stick', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (138, 'icon', 'reading', 'el-icon-reading', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (139, 'icon', 'data-line', 'el-icon-data-line', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (140, 'icon', 'data-board', 'el-icon-data-board', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (141, 'icon', 'pie-chart', 'el-icon-pie-chart', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (142, 'icon', 'data-analysis', 'el-icon-data-analysis', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (143, 'icon', 'collection-tag', 'el-icon-collection-tag', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (144, 'icon', 'film', 'el-icon-film', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (145, 'icon', 'suitcase', 'el-icon-suitcase', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (146, 'icon', 'suitcase-1', 'el-icon-suitcase-1', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (147, 'icon', 'receiving', 'el-icon-receiving', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (148, 'icon', 'collection', 'el-icon-collection', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (149, 'icon', 'files', 'el-icon-files', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (150, 'icon', 'notebook-1', 'el-icon-notebook-1', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (151, 'icon', 'notebook-2', 'el-icon-notebook-2', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (152, 'icon', 'toilet-paper', 'el-icon-toilet-paper', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (153, 'icon', 'office-building', 'el-icon-office-building', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (154, 'icon', 'school', 'el-icon-school', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (155, 'icon', 'table-lamp', 'el-icon-table-lamp', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (156, 'icon', 'no-smoking', 'el-icon-no-smoking', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (157, 'icon', 'smoking', 'el-icon-smoking', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (158, 'icon', 'shopping-cart-full', 'el-icon-shopping-cart-full', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (159, 'icon', 'shopping-cart-1', 'el-icon-shopping-cart-1', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (160, 'icon', 'shopping-cart-2', 'el-icon-shopping-cart-2', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (161, 'icon', 'shopping-bag-1', 'el-icon-shopping-bag-1', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (162, 'icon', 'shopping-bag-2', 'el-icon-shopping-bag-2', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (163, 'icon', 'sold-out', 'el-icon-sold-out', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (164, 'icon', 'sell', 'el-icon-sell', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (165, 'icon', 'present', 'el-icon-present', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (166, 'icon', 'box', 'el-icon-box', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (167, 'icon', 'bank-card', 'el-icon-bank-card', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (168, 'icon', 'money', 'el-icon-money', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (169, 'icon', 'coin', 'el-icon-coin', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (170, 'icon', 'wallet', 'el-icon-wallet', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (171, 'icon', 'discount', 'el-icon-discount', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (172, 'icon', 'price-tag', 'el-icon-price-tag', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (173, 'icon', 'news', 'el-icon-news', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (174, 'icon', 'guide', 'el-icon-guide', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (175, 'icon', 'male', 'el-icon-male', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (176, 'icon', 'female', 'el-icon-female', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (177, 'icon', 'thumb', 'el-icon-thumb', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (178, 'icon', 'cpu', 'el-icon-cpu', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (179, 'icon', 'link', 'el-icon-link', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (180, 'icon', 'connection', 'el-icon-connection', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (181, 'icon', 'open', 'el-icon-open', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (182, 'icon', 'turn-off', 'el-icon-turn-off', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (183, 'icon', 'set-up', 'el-icon-set-up', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (184, 'icon', 'chat-round', 'el-icon-chat-round', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (185, 'icon', 'chat-line-round', 'el-icon-chat-line-round', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (186, 'icon', 'chat-square', 'el-icon-chat-square', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (187, 'icon', 'chat-dot-round', 'el-icon-chat-dot-round', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (188, 'icon', 'chat-dot-square', 'el-icon-chat-dot-square', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (189, 'icon', 'chat-line-square', 'el-icon-chat-line-square', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (190, 'icon', 'message', 'el-icon-message', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (191, 'icon', 'postcard', 'el-icon-postcard', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (192, 'icon', 'position', 'el-icon-position', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (193, 'icon', 'turn-off-microphone', 'el-icon-turn-off-microphone', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (194, 'icon', 'microphone', 'el-icon-microphone', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (195, 'icon', 'close-notification', 'el-icon-close-notification', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (196, 'icon', 'bangzhu', 'el-icon-bangzhu', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (197, 'icon', 'time', 'el-icon-time', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (198, 'icon', 'odometer', 'el-icon-odometer', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (199, 'icon', 'crop', 'el-icon-crop', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (200, 'icon', 'aim', 'el-icon-aim', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (201, 'icon', 'switch-button', 'el-icon-switch-button', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (202, 'icon', 'full-screen', 'el-icon-full-screen', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (203, 'icon', 'copy-document', 'el-icon-copy-document', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (204, 'icon', 'mic', 'el-icon-mic', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (205, 'icon', 'stopwatch', 'el-icon-stopwatch', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (206, 'icon', 'medal-1', 'el-icon-medal-1', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (207, 'icon', 'medal', 'el-icon-medal', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (208, 'icon', 'trophy', 'el-icon-trophy', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (209, 'icon', 'trophy-1', 'el-icon-trophy-1', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (210, 'icon', 'first-aid-kit', 'el-icon-first-aid-kit', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (211, 'icon', 'discover', 'el-icon-discover', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (212, 'icon', 'place', 'el-icon-place', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (213, 'icon', 'location', 'el-icon-location', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (214, 'icon', 'location-outline', 'el-icon-location-outline', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (215, 'icon', 'location-information', 'el-icon-location-information', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (216, 'icon', 'add-location', 'el-icon-add-location', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (217, 'icon', 'delete-location', 'el-icon-delete-location', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (218, 'icon', 'map-location', 'el-icon-map-location', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (219, 'icon', 'alarm-clock', 'el-icon-alarm-clock', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (220, 'icon', 'timer', 'el-icon-timer', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (221, 'icon', 'watch-1', 'el-icon-watch-1', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (222, 'icon', 'watch', 'el-icon-watch', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (223, 'icon', 'lock', 'el-icon-lock', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (224, 'icon', 'unlock', 'el-icon-unlock', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (225, 'icon', 'key', 'el-icon-key', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (226, 'icon', 'service', 'el-icon-service', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (227, 'icon', 'mobile-phone', 'el-icon-mobile-phone', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (228, 'icon', 'bicycle', 'el-icon-bicycle', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (229, 'icon', 'truck', 'el-icon-truck', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (230, 'icon', 'ship', 'el-icon-ship', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (231, 'icon', 'basketball', 'el-icon-basketball', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (232, 'icon', 'football', 'el-icon-football', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (233, 'icon', 'soccer', 'el-icon-soccer', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (234, 'icon', 'baseball', 'el-icon-baseball', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (235, 'icon', 'wind-power', 'el-icon-wind-power', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (236, 'icon', 'light-rain', 'el-icon-light-rain', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (237, 'icon', 'lightning', 'el-icon-lightning', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (238, 'icon', 'heavy-rain', 'el-icon-heavy-rain', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (239, 'icon', 'sunrise', 'el-icon-sunrise', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (240, 'icon', 'sunrise-1', 'el-icon-sunrise-1', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (241, 'icon', 'sunset', 'el-icon-sunset', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (242, 'icon', 'sunny', 'el-icon-sunny', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (243, 'icon', 'cloudy', 'el-icon-cloudy', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (244, 'icon', 'partly-cloudy', 'el-icon-partly-cloudy', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (245, 'icon', 'cloudy-and-sunny', 'el-icon-cloudy-and-sunny', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (246, 'icon', 'moon', 'el-icon-moon', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (247, 'icon', 'moon-night', 'el-icon-moon-night', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (248, 'icon', 'dish', 'el-icon-dish', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (249, 'icon', 'dish-1', 'el-icon-dish-1', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (250, 'icon', 'food', 'el-icon-food', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (251, 'icon', 'chicken', 'el-icon-chicken', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (252, 'icon', 'fork-spoon', 'el-icon-fork-spoon', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (253, 'icon', 'knife-fork', 'el-icon-knife-fork', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (254, 'icon', 'burger', 'el-icon-burger', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (255, 'icon', 'tableware', 'el-icon-tableware', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (256, 'icon', 'sugar', 'el-icon-sugar', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (257, 'icon', 'dessert', 'el-icon-dessert', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (258, 'icon', 'ice-cream', 'el-icon-ice-cream', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (259, 'icon', 'hot-water', 'el-icon-hot-water', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (260, 'icon', 'water-cup', 'el-icon-water-cup', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (261, 'icon', 'coffee-cup', 'el-icon-coffee-cup', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (262, 'icon', 'cold-drink', 'el-icon-cold-drink', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (263, 'icon', 'goblet', 'el-icon-goblet', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (264, 'icon', 'goblet-full', 'el-icon-goblet-full', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (265, 'icon', 'goblet-square', 'el-icon-goblet-square', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (266, 'icon', 'goblet-square-full', 'el-icon-goblet-square-full', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (267, 'icon', 'refrigerator', 'el-icon-refrigerator', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (268, 'icon', 'grape', 'el-icon-grape', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (269, 'icon', 'watermelon', 'el-icon-watermelon', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (270, 'icon', 'cherry', 'el-icon-cherry', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (271, 'icon', 'apple', 'el-icon-apple', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (272, 'icon', 'pear', 'el-icon-pear', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (273, 'icon', 'orange', 'el-icon-orange', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (274, 'icon', 'ice-tea', 'el-icon-ice-tea', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (275, 'icon', 'ice-drink', 'el-icon-ice-drink', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (276, 'icon', 'milk-tea', 'el-icon-milk-tea', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (277, 'icon', 'potato-strips', 'el-icon-potato-strips', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (278, 'icon', 'lollipop', 'el-icon-lollipop', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (279, 'icon', 'ice-cream-square', 'el-icon-ice-cream-square', NULL, '2024-07-30 23:06:45', '2024-07-30 23:06:45');
INSERT INTO `dict_item` (`id`, `dict_type_code`, `item_key`, `item_value`, `description`, `create_time`, `update_time`) VALUES (280, 'icon', '1', '1', '1', '2024-07-30 23:06:45', '2024-07-30 23:06:45');
COMMIT;

-- ----------------------------
-- Table structure for equipment
-- ----------------------------
DROP TABLE IF EXISTS `equipment`;
CREATE TABLE `equipment` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '设备唯一标识符',
  `name_model` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '设备名称及型号，合并名称和型号信息，便于统一管理和查询',
  `specifications` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '设备规格,可为空，描述设备的具体技术参数等信息',
  `manufacturer` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '生产厂家',
  `purchase_date` date DEFAULT NULL COMMENT '购置日期',
  `price` decimal(10,2) DEFAULT NULL COMMENT '设备价格',
  `category_id` int DEFAULT NULL COMMENT '设备分类ID，用于关联设备分类表',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '设备详细描述',
  `lab_id` int DEFAULT NULL COMMENT '实验室ID，用于关联实验室信息表，标识设备所属的实验室',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '设备创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '设备更新时间',
  `count` int DEFAULT NULL COMMENT '设备总数',
  `available_count` int DEFAULT NULL COMMENT '正常使用的设备总数',
  `out_of_service_count` int DEFAULT NULL COMMENT '停止使用的设备总数',
  `under_repair_count` int DEFAULT NULL COMMENT '正在维修设备总数',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `lab_id` (`lab_id`) USING BTREE,
  KEY `category_id` (`category_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='高校实验室设备信息表';

-- ----------------------------
-- Records of equipment
-- ----------------------------
BEGIN;
INSERT INTO `equipment` (`id`, `name_model`, `specifications`, `manufacturer`, `purchase_date`, `price`, `category_id`, `description`, `lab_id`, `created_at`, `updated_at`, `count`, `available_count`, `out_of_service_count`, `under_repair_count`) VALUES (1, '网线', '超五类/六类', '待完善', '2026-04-17', 10.00, 11, '机房实验常用网线', 1, '2026-04-17 19:15:08', '2026-04-17 19:15:08', 100, 100, 0, 0);
INSERT INTO `equipment` (`id`, `name_model`, `specifications`, `manufacturer`, `purchase_date`, `price`, `category_id`, `description`, `lab_id`, `created_at`, `updated_at`, `count`, `available_count`, `out_of_service_count`, `under_repair_count`) VALUES (2, '万用表', '数字万用表', '待完善', '2026-04-17', 150.00, 12, '电工电子实验测量设备', 2, '2026-04-17 19:15:08', '2026-04-17 19:15:08', 30, 30, 0, 0);
INSERT INTO `equipment` (`id`, `name_model`, `specifications`, `manufacturer`, `purchase_date`, `price`, `category_id`, `description`, `lab_id`, `created_at`, `updated_at`, `count`, `available_count`, `out_of_service_count`, `under_repair_count`) VALUES (3, '示波器', '双通道', '待完善', '2026-04-17', 6000.00, 12, '电工电子实验波形测量设备', 2, '2026-04-17 19:15:08', '2026-04-17 19:15:08', 8, 8, 0, 0);
INSERT INTO `equipment` (`id`, `name_model`, `specifications`, `manufacturer`, `purchase_date`, `price`, `category_id`, `description`, `lab_id`, `created_at`, `updated_at`, `count`, `available_count`, `out_of_service_count`, `under_repair_count`) VALUES (4, 'STM32芯片', 'STM32开发芯片', '待完善', '2026-04-17', 50.00, 13, '单片机实验用芯片', 3, '2026-04-17 19:15:08', '2026-04-17 19:15:08', 80, 80, 0, 0);
INSERT INTO `equipment` (`id`, `name_model`, `specifications`, `manufacturer`, `purchase_date`, `price`, `category_id`, `description`, `lab_id`, `created_at`, `updated_at`, `count`, `available_count`, `out_of_service_count`, `under_repair_count`) VALUES (5, '示波器', '工业测试用示波器', '待完善', '2026-04-17', 7000.00, 14, 'PLC实验辅助测试设备', 4, '2026-04-17 19:15:08', '2026-04-17 19:15:08', 6, 6, 0, 0);
INSERT INTO `equipment` (`id`, `name_model`, `specifications`, `manufacturer`, `purchase_date`, `price`, `category_id`, `description`, `lab_id`, `created_at`, `updated_at`, `count`, `available_count`, `out_of_service_count`, `under_repair_count`) VALUES (6, '实验箱', '组成原理实验箱', '待完善', '2026-04-17', 1200.00, 15, '组成原理课程实验设备', 5, '2026-04-17 19:15:08', '2026-04-17 19:15:08', 25, 25, 0, 0);
COMMIT;

-- ----------------------------
-- Table structure for equipment_application
-- ----------------------------
DROP TABLE IF EXISTS `equipment_application`;
CREATE TABLE `equipment_application` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '申请唯一标识符',
  `user_id` int NOT NULL COMMENT '申请人ID，用于关联用户表',
  `apply_date` date NOT NULL COMMENT '申请日期',
  `apply_period` enum('MORNING','AFTERNOON','EVENING','08:40-09:40','10:00-11:40','14:00-15:40','16:00-17:40','19:00-20:40') NOT NULL,
  `equipment_id` int NOT NULL COMMENT '申请实验器材id',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '申请数量，默认为1',
  `status` enum('PENDING','APPROVED','REJECTED','CANCEL','RETURN_PENDING','RETURN_OK','RETURN_FAILED') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'PENDING' COMMENT '申请状态，枚举类型，包括PENDING（待审批）、APPROVED（已批准）、REJECTED（已拒绝），默认为PENDING',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '申请创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '申请更新时间',
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '申请理由',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='实验器材申请数据表';

-- ----------------------------
-- Records of equipment_application
-- ----------------------------
BEGIN;
INSERT INTO `equipment_application` (`id`, `user_id`, `apply_date`, `apply_period`, `equipment_id`, `quantity`, `status`, `created_at`, `updated_at`, `reason`) VALUES (11, 5, '2026-04-18', '08:40-09:40', 1, 3, 'APPROVED', '2026-04-17 19:21:27', '2026-04-17 19:21:27', '12');
COMMIT;

-- ----------------------------
-- Table structure for equipment_category
-- ----------------------------
DROP TABLE IF EXISTS `equipment_category`;
CREATE TABLE `equipment_category` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '分类唯一标识符',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '分类详细描述，可包含分类的特点、适用范围等信息',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '分类创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '分类更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='实验设备分类表';

-- ----------------------------
-- Records of equipment_category
-- ----------------------------
BEGIN;
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (1, '电子设备', '包括示波器、信号发生器、电子测量仪器等，适用于电子工程、通信工程等专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (2, '机械设备', '包括车床、铣床、数控机床等，适用于机械工程、车辆工程等专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (3, '化学仪器', '包括分光光度计、气相色谱仪、液相色谱仪等，适用于化学工程、生物工程等专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (4, '物理仪器', '包括力学实验仪器、热学实验仪器、光学实验仪器等，适用于物理学、材料科学等专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (5, '生物设备', '包括显微镜、离心机、生物反应器等，适用于生物科学、生物技术等专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (6, '计算机设备', '包括电脑、服务器、网络设备等，适用于计算机科学、软件工程等专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (7, '土木工程设备', '包括混凝土搅拌机、压力试验机、测量仪器等，适用于土木工程、工程管理等专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (8, '经济管理设备', '包括多媒体教学设备、案例分析软件等，适用于经济学、工商管理等专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (9, '外语设备', '包括听力设备、口语训练系统等，适用于英语、日语等语言专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (10, '艺术设计设备', '包括绘图仪、3D打印机、设计软件等，适用于视觉传达设计、环境设计等专业。', '2025-01-17 18:40:04', '2025-01-17 18:40:04');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (11, '网络设备', '网络通信相关设备', '2026-04-17 19:15:07', '2026-04-17 19:15:07');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (12, '电子仪器', '电工电子实验仪器', '2026-04-17 19:15:07', '2026-04-17 19:15:07');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (13, '嵌入式设备', '单片机与嵌入式开发设备', '2026-04-17 19:15:07', '2026-04-17 19:15:07');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (14, '工业控制设备', 'PLC与工业控制设备', '2026-04-17 19:15:07', '2026-04-17 19:15:07');
INSERT INTO `equipment_category` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES (15, '原理实验设备', '组成原理实验设备', '2026-04-17 19:15:07', '2026-04-17 19:15:07');
COMMIT;

-- ----------------------------
-- Table structure for equipment_feedback
-- ----------------------------
DROP TABLE IF EXISTS `equipment_feedback`;
CREATE TABLE `equipment_feedback` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '唯一标识一条反馈记录',
  `equipment_application_id` int DEFAULT NULL COMMENT '对应申请记录id',
  `equipment_id` int NOT NULL COMMENT '关联设备，用于确定反馈针对的设备',
  `user_id` int NOT NULL COMMENT '关联用户，记录反馈者信息',
  `feedback_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '用户对设备的具体反馈描述',
  `feedback_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '记录反馈发生的时间',
  `status` enum('PENDING','OK') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '反馈的处理进度状态，枚举类型，大写',
  `contact_info` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '方便处理反馈时与用户沟通',
  `reply_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '对用户反馈的回复内容',
  `reply_time` datetime DEFAULT NULL COMMENT '记录回复的时间',
  `reply_user_id` int DEFAULT NULL COMMENT '回复人id，关联用户表',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='设备反馈表，用于记录用户对设备的反馈信息';

-- ----------------------------
-- Records of equipment_feedback
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for faculty
-- ----------------------------
DROP TABLE IF EXISTS `faculty`;
CREATE TABLE `faculty` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '学院唯一标识符',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '学院名称',
  `dean` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '院长姓名',
  `contact_info` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '学院联系方式，如电话号码或邮箱',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '学院详细描述，可包含学院的历史、专业设置等信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='高校学院信息表';

-- ----------------------------
-- Records of faculty
-- ----------------------------
BEGIN;
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (1, '计算机科学与技术学院', '王明', 'dean_wang@university.edu', '成立于1990年，设有计算机科学与技术、软件工程等专业。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (2, '电子信息工程学院', '李华1', 'dean_li@university.edu', '涵盖电子信息工程、通信工程等专业，拥有先进的实验设备。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (3, '机械工程学院', '张伟', 'dean_zhang@university.edu', '设有机械设计制造及其自动化、车辆工程等专业，注重实践教学。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (4, '材料科学与工程学院', '刘强', 'dean_liu@university.edu', '专注于材料科学与工程、高分子材料与工程等专业，科研成果丰富。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (5, '化学工程与技术学院', '陈丽', 'dean_chen@university.edu', '包括化学工程与工艺、应用化学等专业，实验设施完善。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (6, '生物科学与技术学院', '赵敏', 'dean_zhao@university.edu', '设有生物科学、生物技术等专业，致力于生物领域的前沿研究。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (7, '土木工程学院', '孙涛', 'dean_sun@university.edu', '涵盖土木工程、工程管理等专业，培养了大量建筑行业人才。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (8, '经济管理学院', '周杰', 'dean_zhou@university.edu', '设有经济学、工商管理等专业，注重理论与实践相结合。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (9, '外国语学院', '吴静', 'dean_wu@university.edu', '包括英语、日语等语言专业，培养多语种人才。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (10, '艺术与设计学院', '徐波', 'dean_xu@university.edu', '设有视觉传达设计、环境设计等专业，注重创意与实践。');
INSERT INTO `faculty` (`id`, `name`, `dean`, `contact_info`, `description`) VALUES (11, '11', '11', '111', '11');
COMMIT;

-- ----------------------------
-- Table structure for lab_application
-- ----------------------------
DROP TABLE IF EXISTS `lab_application`;
CREATE TABLE `lab_application` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '申请唯一标识符',
  `user_id` int NOT NULL COMMENT '申请人ID，用于关联用户表',
  `apply_date` date NOT NULL COMMENT '申请日期',
  `apply_period` enum('08:40-09:40','10:00-11:40','14:00-15:40','16:00-17:40','19:00-20:40') NOT NULL COMMENT '申请时间段',
  `lab_id` int NOT NULL COMMENT '申请实验室ID，用于关联实验室表',
  `status` enum('PENDING','APPROVED','REJECTED','CANCEL') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'PENDING' COMMENT '申请状态，枚举类型，包括PENDING（待审批）、APPROVED（已批准）、REJECTED（已拒绝），默认为PENDING',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '申请创建时间',
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '申请更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `user_id` (`user_id`) USING BTREE,
  KEY `lab_id` (`lab_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='实验室申请数据表';

-- ----------------------------
-- Records of lab_application
-- ----------------------------
BEGIN;
INSERT INTO `lab_application` (`id`, `user_id`, `apply_date`, `apply_period`, `lab_id`, `status`, `created_at`, `updated_at`) VALUES (8, 5, '2026-04-18', '10:00-11:40', 1, 'PENDING', '2026-04-17 17:28:14', '2026-04-17 17:28:14');
INSERT INTO `lab_application` (`id`, `user_id`, `apply_date`, `apply_period`, `lab_id`, `status`, `created_at`, `updated_at`) VALUES (9, 5, '2026-04-24', '08:40-09:40', 3, 'PENDING', '2026-04-17 19:22:02', '2026-04-17 19:22:02');
COMMIT;

-- ----------------------------
-- Table structure for laboratory
-- ----------------------------
DROP TABLE IF EXISTS `laboratory`;
CREATE TABLE `laboratory` (
  `regulation` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '实验室规章制度',
  `id` int NOT NULL AUTO_INCREMENT COMMENT '实验室唯一标识符',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实验室名称',
  `faculty_id` int NOT NULL COMMENT '所属学院ID，用于关联学院表',
  `location` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '实验室位置，如楼号和房间号',
  `area` decimal(10,2) DEFAULT NULL COMMENT '实验室面积，单位为平方米',
  `admin_id` bigint DEFAULT NULL COMMENT '实验室负责人姓名',
  `contact_info` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '实验室联系方式，如电话号码或邮箱',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '实验室详细描述，可包含实验室的功能、主要设备等信息',
  `status` enum('AVAILABLE','IN_USE','OUT_OF_SERVICE') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL COMMENT '实验室图片地址',
  `people_count` int DEFAULT '0' COMMENT '实验室人数',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `faculty_id` (`faculty_id`) USING BTREE,
  CONSTRAINT `laboratory_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `faculty` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='高校实验室信息表';

-- ----------------------------
-- Records of laboratory
-- ----------------------------
BEGIN;
INSERT INTO `laboratory` (`regulation`, `id`, `name`, `faculty_id`, `location`, `area`, `admin_id`, `contact_info`, `description`, `status`, `image_url`, `people_count`) VALUES ('按实验室规章制度执行', 1, '机房实验室', 2, '电信楼101', 120.00, NULL, '待完善', '电信院机房实验室', 'AVAILABLE', NULL, 60);
INSERT INTO `laboratory` (`regulation`, `id`, `name`, `faculty_id`, `location`, `area`, `admin_id`, `contact_info`, `description`, `status`, `image_url`, `people_count`) VALUES ('按实验室规章制度执行', 2, '电工电子实验室', 2, '电信楼102', 100.00, NULL, '待完善', '电工电子基础实验室', 'AVAILABLE', NULL, 40);
INSERT INTO `laboratory` (`regulation`, `id`, `name`, `faculty_id`, `location`, `area`, `admin_id`, `contact_info`, `description`, `status`, `image_url`, `people_count`) VALUES ('按实验室规章制度执行', 3, '单片机实验室', 2, '电信楼103', 90.00, NULL, '待完善', '单片机与嵌入式实验室', 'AVAILABLE', NULL, 35);
INSERT INTO `laboratory` (`regulation`, `id`, `name`, `faculty_id`, `location`, `area`, `admin_id`, `contact_info`, `description`, `status`, `image_url`, `people_count`) VALUES ('按实验室规章制度执行', 4, 'PLC实验室', 2, '电信楼104', 95.00, NULL, '待完善', 'PLC控制实验室', 'AVAILABLE', NULL, 35);
INSERT INTO `laboratory` (`regulation`, `id`, `name`, `faculty_id`, `location`, `area`, `admin_id`, `contact_info`, `description`, `status`, `image_url`, `people_count`) VALUES ('按实验室规章制度执行', 5, '组成原理实验室', 2, '电信楼105', 110.00, NULL, '待完善', '计算机组成原理实验室', 'AVAILABLE', NULL, 45);
COMMIT;

-- ----------------------------
-- Table structure for maintenance_record
-- ----------------------------
DROP TABLE IF EXISTS `maintenance_record`;
CREATE TABLE `maintenance_record` (
  `success_count` int DEFAULT NULL COMMENT '维修成功的数量',
  `id` int NOT NULL AUTO_INCREMENT COMMENT '主键，自增',
  `equipment_id` int NOT NULL COMMENT '关联设备表的外键，标识所属设备',
  `user_id` int NOT NULL COMMENT '上报人id（关联用户表）',
  `fault_description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '故障描述',
  `maintenance_status` enum('PENDING','SUCCESS','PARTIAL_FAILED','ALL_FAILED') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'PENDING' COMMENT '维修状态',
  `maintenance_cost` decimal(10,2) DEFAULT NULL COMMENT '维修费用',
  `maintenance_remarks` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '维修备注',
  `maintenance_person` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '维修人员',
  `maintenance_contact` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL COMMENT '维修人员联系方式',
  `quantity` int NOT NULL DEFAULT '1' COMMENT '申请维修的设备数量（默认为1）',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '记录创建时间',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '记录更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='维修记录表';

-- ----------------------------
-- Records of maintenance_record
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
BEGIN;
INSERT INTO `notice` (`id`, `title`, `content`, `time`) VALUES (25, '春节放假通知', '根据国家节假日安排，公司春节放假时间为2025年2月10日至2025年2月16日，共7天。放假期间，各部门需做好安全检查工作，确保公司财产安全。', '2025-01-10 09:00:00');
INSERT INTO `notice` (`id`, `title`, `content`, `time`) VALUES (26, '新项目启动会议通知', '公司将于2025年1月20日下午2点在会议室3召开新项目启动会议，会议内容包括项目背景介绍、团队组建方案、工作分工安排等，各部门负责人及相关人员务必准时参加。', '2025-01-12 10:00:00');
INSERT INTO `notice` (`id`, `title`, `content`, `time`) VALUES (27, '员工培训通知', '为提升员工专业技能，公司将于2025年1月23日至2025年1月25日举办为期3天的员工培训活动，培训地点在公司培训中心，培训内容涵盖行业最新技术动态、项目管理方法、沟通技巧等方面，全体员工需按时参加。', '2025-01-14 11:00:00');
COMMIT;

-- ----------------------------
-- Table structure for sys_dict
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict`;
CREATE TABLE `sys_dict` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `dict_type_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '字典编码',
  `dict_type_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '字典名称',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci COMMENT '描述',
  `sort_order` int NOT NULL DEFAULT '0' COMMENT '排序',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_dict_type_code` (`dict_type_code`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC COMMENT='系统字典表';

-- ----------------------------
-- Records of sys_dict
-- ----------------------------
BEGIN;
INSERT INTO `sys_dict` (`id`, `dict_type_code`, `dict_type_name`, `description`, `sort_order`, `create_time`, `update_time`) VALUES (1, 'icon', '图标', '系统图标字典表', 0, '2024-07-30 21:53:19', '2024-07-30 21:53:19');
COMMIT;

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu` (
  `role` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '菜单角色',
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '菜单名称',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '菜单路径',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '菜单图标',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '描述',
  `pid` int DEFAULT NULL COMMENT '菜单父id',
  `page_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '页面路径',
  `sort_num` int DEFAULT NULL COMMENT '排序',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
BEGIN;
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('EXPERIMENTER,SADMIN,ADMIN', 26, '首页', '/showView', 'el-icon-s-data', '数据', NULL, 'ShowView', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('ADMIN,EXPERIMENTER,SADMIN', 34, '个人中心', NULL, 'el-icon-user', NULL, NULL, NULL, 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('ADMIN,EXPERIMENTER,SADMIN', 35, '个人信息', '/personInfo', 'el-icon-info', NULL, 34, 'PersonInfo', 3);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('ADMIN,EXPERIMENTER,SADMIN', 36, '密码修改', '/password', 'el-icon-lock', NULL, 34, 'Password', 4);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN', 47, '通知管理', '/notices', 'el-icon-s-promotion', NULL, 75, 'NoticeList', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN', 60, '超级管理员', NULL, 'el-icon-s-tools', '超级管理员权限', NULL, NULL, 8);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN', 61, '菜单管理', '/menu', 'el-icon-menu', NULL, 60, 'Menu', 10);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN', 62, '图标字典', '/iconItem', 'el-icon-picture-outline-round', NULL, 60, 'IconItem', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN,ADMIN', 63, '学院管理', '/facultyManager', 'el-icon-office-building', NULL, 75, 'FacultyManager', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN,ADMIN', 64, '实验室管理', '/laboratoryManager', 'el-icon-house', NULL, 75, 'LaboratoryManager', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('ADMIN,SADMIN', 65, '设备分类管理', '/equipmentCategoryManager', 'el-icon-menu', NULL, 75, 'EquipmentCategoryManager', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN,ADMIN', 66, '实验设备管理', '/equipmentManager', 'el-icon-edit', NULL, 75, 'EquipmentManager', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN,EXPERIMENTER,ADMIN', 67, '实验室申请管理', '/labApplicationManager', 'el-icon-price-tag', NULL, 76, 'LabApplicationManager', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('EXPERIMENTER', 69, '实验室申请', '/laboratoryApplication', 'el-icon-s-order', NULL, 76, 'LaboratoryApplication', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('EXPERIMENTER', 70, '实验设备申请', '/equipmentApplication', 'el-icon-s-flag', NULL, 76, 'EquipmentApplication', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN,EXPERIMENTER,ADMIN', 71, '实验设备申请管理', '/equipmentApplicationManager', 'el-icon-price-tag', NULL, 76, 'EquipmentApplicationManager', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN,ADMIN,EXPERIMENTER', 72, '设备维修记录管理', '/maintenanceRecordManager', 'el-icon-document-checked', NULL, 75, 'MaintenanceRecordManager', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN,EXPERIMENTER,ADMIN', 73, '设备反馈记录管理', '/equipmentFeedbackManager', 'el-icon-warning', NULL, 75, 'EquipmentFeedbackManager', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN', 74, '用户管理', '/userManager', 'el-icon-s-custom', NULL, 75, 'UserManager', 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN,EXPERIMENTER,ADMIN', 75, '管理中心', NULL, 'el-icon-menu', NULL, NULL, NULL, 1);
INSERT INTO `sys_menu` (`role`, `id`, `name`, `path`, `icon`, `description`, `pid`, `page_path`, `sort_num`) VALUES ('SADMIN,EXPERIMENTER,ADMIN', 76, '预约申请中心', NULL, 'el-icon-document-copy', NULL, NULL, NULL, 2);
COMMIT;

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `role` enum('ADMIN','EXPERIMENTER','SADMIN') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` enum('PENDING_REVIEW','REVIEW_SUCCESS','REVIEW_FAILED') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'PENDING_REVIEW',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `username` (`username`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
BEGIN;
INSERT INTO `user` (`id`, `username`, `name`, `password`, `role`, `status`, `phone`, `email`, `created_at`, `updated_at`) VALUES (1, 'Sadmin', '小明', '$2a$10$lyVkIdgmWJWS7sEIr5jHte2x3d2JOmwCsi.Dh8/u2.Mo3Dwq15xh6', 'SADMIN', 'REVIEW_SUCCESS', '1525252', '17961456081@qq.com', '2025-01-14 01:31:04', '2025-01-19 19:42:07');
INSERT INTO `user` (`id`, `username`, `name`, `password`, `role`, `status`, `phone`, `email`, `created_at`, `updated_at`) VALUES (4, 'admin', '张三', '$2a$10$lyVkIdgmWJWS7sEIr5jHte2x3d2JOmwCsi.Dh8/u2.Mo3Dwq15xh6', 'ADMIN', 'REVIEW_SUCCESS', '13800138000', 'zhangsan@example.com', '2025-01-17 18:35:10', '2025-01-19 20:23:58');
INSERT INTO `user` (`id`, `username`, `name`, `password`, `role`, `status`, `phone`, `email`, `created_at`, `updated_at`) VALUES (5, 'user', '李四', '$2a$10$lyVkIdgmWJWS7sEIr5jHte2x3d2JOmwCsi.Dh8/u2.Mo3Dwq15xh6', 'EXPERIMENTER', 'REVIEW_SUCCESS', '13900139000', 'lisi@example.com', '2025-01-17 18:35:10', '2026-04-17 16:30:21');
INSERT INTO `user` (`id`, `username`, `name`, `password`, `role`, `status`, `phone`, `email`, `created_at`, `updated_at`) VALUES (6, 'admin003', '王五', 'e10adc3949ba59abbe56e057f20f883e', 'ADMIN', 'REVIEW_SUCCESS', '13700137000', 'wangwu@example.com', '2025-01-17 18:35:10', '2025-01-17 18:35:10');
INSERT INTO `user` (`id`, `username`, `name`, `password`, `role`, `status`, `phone`, `email`, `created_at`, `updated_at`) VALUES (7, 'admin004', '赵六', 'e10adc3949ba59abbe56e057f20f883e', 'ADMIN', 'REVIEW_SUCCESS', '13600136000', 'zhaoliu@example.com', '2025-01-17 18:35:10', '2025-01-17 18:35:10');
INSERT INTO `user` (`id`, `username`, `name`, `password`, `role`, `status`, `phone`, `email`, `created_at`, `updated_at`) VALUES (8, 'admin005', '孙七', 'e10adc3949ba59abbe56e057f20f883e', 'ADMIN', 'REVIEW_SUCCESS', '13500135000', 'sunqi@example.com', '2025-01-17 18:35:10', '2025-01-17 18:35:10');
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
