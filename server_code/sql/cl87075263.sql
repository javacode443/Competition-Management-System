-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl87075263
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl87075263`
--

/*!40000 DROP DATABASE IF EXISTS `cl87075263`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl87075263` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl87075263`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/swiperPicture3.jpg');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jiaoshi`
--

DROP TABLE IF EXISTS `jiaoshi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jiaoshi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jiaoshigonghao` varchar(200) NOT NULL COMMENT '教师工号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `jiaoshixingming` varchar(200) NOT NULL COMMENT '教师姓名',
  `touxiang` longtext COMMENT '头像',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  PRIMARY KEY (`id`),
  UNIQUE KEY `jiaoshigonghao` (`jiaoshigonghao`)
) ENGINE=InnoDB AUTO_INCREMENT=1711873503560 DEFAULT CHARSET=utf8 COMMENT='教师';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jiaoshi`
--

LOCK TABLES `jiaoshi` WRITE;
/*!40000 ALTER TABLE `jiaoshi` DISABLE KEYS */;
INSERT INTO `jiaoshi` VALUES (41,'2024-03-31 08:20:46','教师工号1','123456','教师姓名1','file/jiaoshiTouxiang1.jpg','19819881111','男'),(42,'2024-03-31 08:20:46','教师工号2','123456','教师姓名2','file/jiaoshiTouxiang2.jpg','19819881112','男'),(43,'2024-03-31 08:20:46','教师工号3','123456','教师姓名3','file/jiaoshiTouxiang3.jpg','19819881113','男'),(44,'2024-03-31 08:20:46','教师工号4','123456','教师姓名4','file/jiaoshiTouxiang4.jpg','19819881114','男'),(45,'2024-03-31 08:20:46','教师工号5','123456','教师姓名5','file/jiaoshiTouxiang5.jpg','19819881115','男'),(1711873503559,'2024-03-31 08:25:03','111','111','李元刚','file/1711873497062.jpg','13221211111','男');
/*!40000 ALTER TABLE `jiaoshi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jingsaijieguo`
--

DROP TABLE IF EXISTS `jingsaijieguo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jingsaijieguo` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jingsaimingcheng` varchar(200) NOT NULL COMMENT '竞赛名称',
  `jingsaitupian` longtext COMMENT '竞赛图片',
  `jingsaixueke` varchar(200) NOT NULL COMMENT '竞赛学科',
  `jingsairenshu` int(11) DEFAULT NULL COMMENT '竞赛人数',
  `jingsaishijian` varchar(200) NOT NULL COMMENT '竞赛时间',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `jutirenwu` varchar(200) DEFAULT NULL COMMENT '具体任务',
  `baomingshijian` datetime DEFAULT NULL COMMENT '报名时间',
  `jieguo` longtext COMMENT '结果',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711873644270 DEFAULT CHARSET=utf8 COMMENT='竞赛结果';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jingsaijieguo`
--

LOCK TABLES `jingsaijieguo` WRITE;
/*!40000 ALTER TABLE `jingsaijieguo` DISABLE KEYS */;
INSERT INTO `jingsaijieguo` VALUES (71,'2024-03-31 08:20:46','竞赛名称1','file/jingsaijieguoJingsaitupian1.jpg,file/jingsaijieguoJingsaitupian2.jpg,file/jingsaijieguoJingsaitupian3.jpg','竞赛学科1',1,'竞赛时间1','教师工号1','教师姓名1','学号1','学生姓名1','具体任务1','2024-03-31 16:20:46','结果1'),(72,'2024-03-31 08:20:46','竞赛名称2','file/jingsaijieguoJingsaitupian2.jpg,file/jingsaijieguoJingsaitupian3.jpg,file/jingsaijieguoJingsaitupian4.jpg','竞赛学科2',2,'竞赛时间2','教师工号2','教师姓名2','学号2','学生姓名2','具体任务2','2024-03-31 16:20:46','结果2'),(73,'2024-03-31 08:20:46','竞赛名称3','file/jingsaijieguoJingsaitupian3.jpg,file/jingsaijieguoJingsaitupian4.jpg,file/jingsaijieguoJingsaitupian5.jpg','竞赛学科3',3,'竞赛时间3','教师工号3','教师姓名3','学号3','学生姓名3','具体任务3','2024-03-31 16:20:46','结果3'),(74,'2024-03-31 08:20:46','竞赛名称4','file/jingsaijieguoJingsaitupian4.jpg,file/jingsaijieguoJingsaitupian5.jpg,file/jingsaijieguoJingsaitupian6.jpg','竞赛学科4',4,'竞赛时间4','教师工号4','教师姓名4','学号4','学生姓名4','具体任务4','2024-03-31 16:20:46','结果4'),(75,'2024-03-31 08:20:46','竞赛名称5','file/jingsaijieguoJingsaitupian5.jpg,file/jingsaijieguoJingsaitupian6.jpg,file/jingsaijieguoJingsaitupian7.jpg','竞赛学科5',5,'竞赛时间5','教师工号5','教师姓名5','学号5','学生姓名5','具体任务5','2024-03-31 16:20:46','结果5'),(76,'2024-03-31 08:20:46','竞赛名称6','file/jingsaijieguoJingsaitupian6.jpg,file/jingsaijieguoJingsaitupian7.jpg,file/jingsaijieguoJingsaitupian8.jpg','竞赛学科6',6,'竞赛时间6','教师工号6','教师姓名6','学号6','学生姓名6','具体任务6','2024-03-31 16:20:46','结果6'),(1711873644269,'2024-03-31 08:27:23','高校综合测评管理系统的设计与实现','file/1711873523809.jpg','高校综合测评管理系统的设计与实现',20,'2024-03-31 16:25:29','111','李元刚','11','李玉','福娃恶妇','2024-03-31 16:26:34','德萨瓦恶搞文案');
/*!40000 ALTER TABLE `jingsaijieguo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jingsaixiangmu`
--

DROP TABLE IF EXISTS `jingsaixiangmu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jingsaixiangmu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jingsaimingcheng` varchar(200) NOT NULL COMMENT '竞赛名称',
  `jingsaitupian` longtext COMMENT '竞赛图片',
  `jingsaixueke` varchar(200) NOT NULL COMMENT '竞赛学科',
  `jingsairenshu` varchar(200) DEFAULT NULL COMMENT '竞赛人数',
  `jingsaiguize` longtext COMMENT '竞赛规则',
  `jingsaishijian` datetime NOT NULL COMMENT '竞赛时间',
  `jingsaixiangqing` longtext COMMENT '竞赛详情',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711873535703 DEFAULT CHARSET=utf8 COMMENT='竞赛项目';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jingsaixiangmu`
--

LOCK TABLES `jingsaixiangmu` WRITE;
/*!40000 ALTER TABLE `jingsaixiangmu` DISABLE KEYS */;
INSERT INTO `jingsaixiangmu` VALUES (51,'2024-03-31 08:20:46','竞赛名称1','file/jingsaixiangmuJingsaitupian1.jpg,file/jingsaixiangmuJingsaitupian2.jpg,file/jingsaixiangmuJingsaitupian3.jpg','竞赛学科1','竞赛人数1','竞赛规则1','2024-03-31 16:20:46','竞赛详情1','教师工号1','教师姓名1','是',''),(52,'2024-03-31 08:20:46','竞赛名称2','file/jingsaixiangmuJingsaitupian2.jpg,file/jingsaixiangmuJingsaitupian3.jpg,file/jingsaixiangmuJingsaitupian4.jpg','竞赛学科2','竞赛人数2','竞赛规则2','2024-03-31 16:20:46','竞赛详情2','教师工号2','教师姓名2','是',''),(53,'2024-03-31 08:20:46','竞赛名称3','file/jingsaixiangmuJingsaitupian3.jpg,file/jingsaixiangmuJingsaitupian4.jpg,file/jingsaixiangmuJingsaitupian5.jpg','竞赛学科3','竞赛人数3','竞赛规则3','2024-03-31 16:20:46','竞赛详情3','教师工号3','教师姓名3','是',''),(54,'2024-03-31 08:20:46','竞赛名称4','file/jingsaixiangmuJingsaitupian4.jpg,file/jingsaixiangmuJingsaitupian5.jpg,file/jingsaixiangmuJingsaitupian6.jpg','竞赛学科4','竞赛人数4','竞赛规则4','2024-03-31 16:20:46','竞赛详情4','教师工号4','教师姓名4','是',''),(55,'2024-03-31 08:20:46','竞赛名称5','file/jingsaixiangmuJingsaitupian5.jpg,file/jingsaixiangmuJingsaitupian6.jpg,file/jingsaixiangmuJingsaitupian7.jpg','竞赛学科5','竞赛人数5','竞赛规则5','2024-03-31 16:20:46','竞赛详情5','教师工号5','教师姓名5','是',''),(56,'2024-03-31 08:20:46','竞赛名称6','file/jingsaixiangmuJingsaitupian6.jpg,file/jingsaixiangmuJingsaitupian7.jpg,file/jingsaixiangmuJingsaitupian8.jpg','竞赛学科6','竞赛人数6','竞赛规则6','2024-03-31 16:20:46','竞赛详情6','教师工号6','教师姓名6','是',''),(1711873535702,'2024-03-31 08:25:35','高校综合测评管理系统的设计与实现','file/1711873523809.jpg','高校综合测评管理系统的设计与实现','20','高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现','2024-03-31 16:25:29','<p><span style=\"color: rgb(2, 44, 78); background-color: rgb(238, 238, 238); font-size: 24px;\">高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现</span></p>','111','李元刚','是','同意');
/*!40000 ALTER TABLE `jingsaixiangmu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jingsaixiangmushenqing`
--

DROP TABLE IF EXISTS `jingsaixiangmushenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jingsaixiangmushenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `jingsaimingcheng` varchar(200) NOT NULL COMMENT '竞赛名称',
  `jingsaitupian` longtext COMMENT '竞赛图片',
  `jingsaixueke` varchar(200) NOT NULL COMMENT '竞赛学科',
  `jingsairenshu` int(11) DEFAULT NULL COMMENT '竞赛人数',
  `jingsaishijian` varchar(200) NOT NULL COMMENT '竞赛时间',
  `jiaoshigonghao` varchar(200) DEFAULT NULL COMMENT '教师工号',
  `jiaoshixingming` varchar(200) DEFAULT NULL COMMENT '教师姓名',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  `xuehao` varchar(200) DEFAULT NULL COMMENT '学号',
  `xueshengxingming` varchar(200) DEFAULT NULL COMMENT '学生姓名',
  `jutirenwu` varchar(200) DEFAULT NULL COMMENT '具体任务',
  `baomingshijian` datetime DEFAULT NULL COMMENT '报名时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711873597822 DEFAULT CHARSET=utf8 COMMENT='竞赛项目申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jingsaixiangmushenqing`
--

LOCK TABLES `jingsaixiangmushenqing` WRITE;
/*!40000 ALTER TABLE `jingsaixiangmushenqing` DISABLE KEYS */;
INSERT INTO `jingsaixiangmushenqing` VALUES (61,'2024-03-31 08:20:46','竞赛名称1','file/jingsaixiangmushenqingJingsaitupian1.jpg,file/jingsaixiangmushenqingJingsaitupian2.jpg,file/jingsaixiangmushenqingJingsaitupian3.jpg','竞赛学科1',1,'竞赛时间1','教师工号1','教师姓名1','是','','学号1','学生姓名1','具体任务1','2024-03-31 16:20:46'),(62,'2024-03-31 08:20:46','竞赛名称2','file/jingsaixiangmushenqingJingsaitupian2.jpg,file/jingsaixiangmushenqingJingsaitupian3.jpg,file/jingsaixiangmushenqingJingsaitupian4.jpg','竞赛学科2',2,'竞赛时间2','教师工号2','教师姓名2','是','','学号2','学生姓名2','具体任务2','2024-03-31 16:20:46'),(63,'2024-03-31 08:20:46','竞赛名称3','file/jingsaixiangmushenqingJingsaitupian3.jpg,file/jingsaixiangmushenqingJingsaitupian4.jpg,file/jingsaixiangmushenqingJingsaitupian5.jpg','竞赛学科3',3,'竞赛时间3','教师工号3','教师姓名3','是','','学号3','学生姓名3','具体任务3','2024-03-31 16:20:46'),(64,'2024-03-31 08:20:46','竞赛名称4','file/jingsaixiangmushenqingJingsaitupian4.jpg,file/jingsaixiangmushenqingJingsaitupian5.jpg,file/jingsaixiangmushenqingJingsaitupian6.jpg','竞赛学科4',4,'竞赛时间4','教师工号4','教师姓名4','是','','学号4','学生姓名4','具体任务4','2024-03-31 16:20:46'),(65,'2024-03-31 08:20:46','竞赛名称5','file/jingsaixiangmushenqingJingsaitupian5.jpg,file/jingsaixiangmushenqingJingsaitupian6.jpg,file/jingsaixiangmushenqingJingsaitupian7.jpg','竞赛学科5',5,'竞赛时间5','教师工号5','教师姓名5','是','','学号5','学生姓名5','具体任务5','2024-03-31 16:20:46'),(66,'2024-03-31 08:20:46','竞赛名称6','file/jingsaixiangmushenqingJingsaitupian6.jpg,file/jingsaixiangmushenqingJingsaitupian7.jpg,file/jingsaixiangmushenqingJingsaitupian8.jpg','竞赛学科6',6,'竞赛时间6','教师工号6','教师姓名6','是','','学号6','学生姓名6','具体任务6','2024-03-31 16:20:46'),(1711873597821,'2024-03-31 08:26:37','高校综合测评管理系统的设计与实现','file/1711873523809.jpg','高校综合测评管理系统的设计与实现',20,'2024-03-31 16:25:29','111','李元刚','是','同意','11','李玉','福娃恶妇','2024-03-31 16:26:34');
/*!40000 ALTER TABLE `jingsaixiangmushenqing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-03-31 08:20:46','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common45\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common10\",\"menu\":\"管理员管理\",\"unicode\":\"&#xedd1;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"教师\",\"menuJump\":\"列表\",\"tableName\":\"jiaoshi\"}],\"fontClass\":\"icon-user4\",\"menu\":\"教师管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-wenzi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"学生\",\"menuJump\":\"列表\",\"tableName\":\"xuesheng\"}],\"fontClass\":\"icon-user4\",\"menu\":\"学生管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"竞赛项目\",\"menuJump\":\"列表\",\"tableName\":\"jingsaixiangmu\"}],\"fontClass\":\"icon-common26\",\"menu\":\"竞赛项目管理\",\"unicode\":\"&#xee2b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"结果发布\"],\"menu\":\"竞赛项目申请\",\"menuJump\":\"列表\",\"tableName\":\"jingsaixiangmushenqing\"}],\"fontClass\":\"icon-common16\",\"menu\":\"竞赛项目申请管理\",\"unicode\":\"&#xedfd;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"竞赛结果\",\"menuJump\":\"列表\",\"tableName\":\"jingsaijieguo\"}],\"fontClass\":\"icon-common12\",\"menu\":\"竞赛结果管理\",\"unicode\":\"&#xedf4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-phone\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"新闻资讯\",\"menuJump\":\"列表\",\"tableName\":\"xinwenzixun\"}],\"fontClass\":\"icon-common28\",\"menu\":\"新闻资讯管理\",\"unicode\":\"&#xee2d;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"竞赛报名\"],\"menu\":\"竞赛项目\",\"menuJump\":\"列表\",\"tableName\":\"jingsaixiangmu\"}],\"menu\":\"竞赛项目管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"竞赛项目申请\",\"menuJump\":\"列表\",\"tableName\":\"jingsaixiangmushenqing\"}],\"fontClass\":\"icon-common16\",\"menu\":\"竞赛项目申请管理\",\"unicode\":\"&#xedfd;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"竞赛结果\",\"menuJump\":\"列表\",\"tableName\":\"jingsaijieguo\"}],\"fontClass\":\"icon-common12\",\"menu\":\"竞赛结果管理\",\"unicode\":\"&#xedf4;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"竞赛报名\"],\"menu\":\"竞赛项目\",\"menuJump\":\"列表\",\"tableName\":\"jingsaixiangmu\"}],\"menu\":\"竞赛项目管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"学生\",\"tableName\":\"xuesheng\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"竞赛项目\",\"menuJump\":\"列表\",\"tableName\":\"jingsaixiangmu\"}],\"fontClass\":\"icon-common26\",\"menu\":\"竞赛项目管理\",\"unicode\":\"&#xee2b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"审核\",\"删除\"],\"menu\":\"竞赛项目申请\",\"menuJump\":\"列表\",\"tableName\":\"jingsaixiangmushenqing\"}],\"fontClass\":\"icon-common16\",\"menu\":\"竞赛项目申请管理\",\"unicode\":\"&#xedfd;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-form\",\"buttons\":[\"查看\"],\"menu\":\"竞赛结果\",\"menuJump\":\"列表\",\"tableName\":\"jingsaijieguo\"}],\"fontClass\":\"icon-common12\",\"menu\":\"竞赛结果管理\",\"unicode\":\"&#xedf4;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"竞赛报名\"],\"menu\":\"竞赛项目\",\"menuJump\":\"列表\",\"tableName\":\"jingsaixiangmu\"}],\"menu\":\"竞赛项目管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"是\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"教师\",\"tableName\":\"jiaoshi\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,1,'admin','users','管理员','lm3gduepv6xtfl7mulxrqxghc2trjfis','2024-03-31 08:24:06','2024-03-31 09:27:11'),(2,1711873503559,'111','jiaoshi','管理员','8bdb2p4ao0d0qjhbxymp4fg5pb8syf74','2024-03-31 08:25:11','2024-03-31 09:27:44'),(3,1711873577565,'11','xuesheng','学生','d894pxnarocyz4lbn9be7rj8kk0p9fdb','2024-03-31 08:26:22','2024-03-31 09:26:22');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-03-31 08:20:46','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xinwenzixun`
--

DROP TABLE IF EXISTS `xinwenzixun`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xinwenzixun` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) NOT NULL COMMENT '标题',
  `jianjie` varchar(200) DEFAULT NULL COMMENT '简介',
  `tupian` longtext NOT NULL COMMENT '图片',
  `neirong` longtext NOT NULL COMMENT '内容',
  `fabushijian` date DEFAULT NULL COMMENT '发布时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1711873481007 DEFAULT CHARSET=utf8 COMMENT='新闻资讯';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xinwenzixun`
--

LOCK TABLES `xinwenzixun` WRITE;
/*!40000 ALTER TABLE `xinwenzixun` DISABLE KEYS */;
INSERT INTO `xinwenzixun` VALUES (81,'2024-03-31 08:20:46','标题1','简介1','file/xinwenzixunTupian1.jpg,file/xinwenzixunTupian2.jpg,file/xinwenzixunTupian3.jpg','内容1','2024-03-31'),(82,'2024-03-31 08:20:46','标题2','简介2','file/xinwenzixunTupian2.jpg,file/xinwenzixunTupian3.jpg,file/xinwenzixunTupian4.jpg','内容2','2024-03-31'),(83,'2024-03-31 08:20:46','标题3','简介3','file/xinwenzixunTupian3.jpg,file/xinwenzixunTupian4.jpg,file/xinwenzixunTupian5.jpg','内容3','2024-03-31'),(84,'2024-03-31 08:20:46','标题4','简介4','file/xinwenzixunTupian4.jpg,file/xinwenzixunTupian5.jpg,file/xinwenzixunTupian6.jpg','内容4','2024-03-31'),(85,'2024-03-31 08:20:46','标题5','简介5','file/xinwenzixunTupian5.jpg,file/xinwenzixunTupian6.jpg,file/xinwenzixunTupian7.jpg','内容5','2024-03-31'),(86,'2024-03-31 08:20:46','标题6','简介6','file/xinwenzixunTupian6.jpg,file/xinwenzixunTupian7.jpg,file/xinwenzixunTupian8.jpg','内容6','2024-03-31'),(1711873481006,'2024-03-31 08:24:40','高校综合测评管理系统的设计与实现','高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现','file/1711873479827.jpg','<p><span style=\"color: rgb(2, 44, 78); background-color: rgb(238, 238, 238); font-size: 24px;\">高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现高校综合测评管理系统的设计与实现</span></p>','2024-03-31');
/*!40000 ALTER TABLE `xinwenzixun` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xuesheng`
--

DROP TABLE IF EXISTS `xuesheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xuesheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xuehao` varchar(200) NOT NULL COMMENT '学号',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `xueshengxingming` varchar(200) NOT NULL COMMENT '学生姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  `shenfenzhenghao` varchar(200) DEFAULT NULL COMMENT '身份证号',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xuehao` (`xuehao`)
) ENGINE=InnoDB AUTO_INCREMENT=1711873577566 DEFAULT CHARSET=utf8 COMMENT='学生';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xuesheng`
--

LOCK TABLES `xuesheng` WRITE;
/*!40000 ALTER TABLE `xuesheng` DISABLE KEYS */;
INSERT INTO `xuesheng` VALUES (31,'2024-03-31 08:20:46','学号1','123456','学生姓名1','file/xueshengTouxiang1.jpg','男','19819881111','441622200101010001'),(32,'2024-03-31 08:20:46','学号2','123456','学生姓名2','file/xueshengTouxiang2.jpg','男','19819881112','441622200202020002'),(33,'2024-03-31 08:20:46','学号3','123456','学生姓名3','file/xueshengTouxiang3.jpg','男','19819881113','441622200303030003'),(34,'2024-03-31 08:20:46','学号4','123456','学生姓名4','file/xueshengTouxiang4.jpg','男','19819881114','441622200404040004'),(35,'2024-03-31 08:20:46','学号5','123456','学生姓名5','file/xueshengTouxiang5.jpg','男','19819881115','441622200505050005'),(1711873577565,'2024-03-31 08:26:17','11','11','李玉','file/1711873567640.jpg','女','13212121211','441212222121221120');
/*!40000 ALTER TABLE `xuesheng` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-01 10:50:04
