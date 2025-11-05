-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl10822259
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
-- Current Database: `cl10822259`
--

/*!40000 DROP DATABASE IF EXISTS `cl10822259`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl10822259` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl10822259`;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `adminid` bigint(20) DEFAULT NULL COMMENT '管理员id',
  `ask` longtext COMMENT '提问内容',
  `reply` longtext COMMENT '回复内容',
  `isreply` int(11) DEFAULT NULL COMMENT '是否回复',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8 COMMENT='客服聊天';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat`
--

LOCK TABLES `chat` WRITE;
/*!40000 ALTER TABLE `chat` DISABLE KEYS */;
INSERT INTO `chat` VALUES (131,'2024-04-14 07:19:49',1,'提问内容1','回复内容1',1,1),(132,'2024-04-14 07:19:49',2,'提问内容2','回复内容2',2,2),(133,'2024-04-14 07:19:49',3,'提问内容3','回复内容3',3,3),(134,'2024-04-14 07:19:49',4,'提问内容4','回复内容4',4,4),(135,'2024-04-14 07:19:49',5,'提问内容5','回复内容5',5,5),(136,'2024-04-14 07:19:49',6,'提问内容6','回复内容6',6,6);
/*!40000 ALTER TABLE `chat` ENABLE KEYS */;
UNLOCK TABLES;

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
-- Table structure for table `dingdanpingjia`
--

DROP TABLE IF EXISTS `dingdanpingjia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dingdanpingjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) DEFAULT NULL COMMENT '订单编号',
  `paishezhuti` varchar(200) DEFAULT NULL COMMENT '拍摄主题',
  `yingyeshijian` date DEFAULT NULL COMMENT '营业时间',
  `paishedidian` varchar(200) DEFAULT NULL COMMENT '拍摄地点',
  `sheyingshixingming` varchar(200) DEFAULT NULL COMMENT '摄影师姓名',
  `fuwuneirong` longtext COMMENT '服务内容',
  `jiage` double DEFAULT NULL COMMENT '价格',
  `jiaofushijian` datetime DEFAULT NULL COMMENT '交付时间',
  `tupian` longtext COMMENT '图片',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `pingjiashijian` datetime DEFAULT NULL COMMENT '评价时间',
  `pingjianeirong` longtext COMMENT '评价内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8 COMMENT='订单评价';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dingdanpingjia`
--

LOCK TABLES `dingdanpingjia` WRITE;
/*!40000 ALTER TABLE `dingdanpingjia` DISABLE KEYS */;
INSERT INTO `dingdanpingjia` VALUES (101,'2024-04-14 07:19:49','订单编号1','拍摄主题1','2024-04-14','拍摄地点1','摄影师姓名1','服务内容1',1,'2024-04-14 15:19:49','file/dingdanpingjiaTupian1.jpg,file/dingdanpingjiaTupian2.jpg,file/dingdanpingjiaTupian3.jpg','用户账号1','用户姓名1','2024-04-14 15:19:49','评价内容1'),(102,'2024-04-14 07:19:49','订单编号2','拍摄主题2','2024-04-14','拍摄地点2','摄影师姓名2','服务内容2',2,'2024-04-14 15:19:49','file/dingdanpingjiaTupian2.jpg,file/dingdanpingjiaTupian3.jpg,file/dingdanpingjiaTupian4.jpg','用户账号2','用户姓名2','2024-04-14 15:19:49','评价内容2'),(103,'2024-04-14 07:19:49','订单编号3','拍摄主题3','2024-04-14','拍摄地点3','摄影师姓名3','服务内容3',3,'2024-04-14 15:19:49','file/dingdanpingjiaTupian3.jpg,file/dingdanpingjiaTupian4.jpg,file/dingdanpingjiaTupian5.jpg','用户账号3','用户姓名3','2024-04-14 15:19:49','评价内容3'),(104,'2024-04-14 07:19:49','订单编号4','拍摄主题4','2024-04-14','拍摄地点4','摄影师姓名4','服务内容4',4,'2024-04-14 15:19:49','file/dingdanpingjiaTupian4.jpg,file/dingdanpingjiaTupian5.jpg,file/dingdanpingjiaTupian6.jpg','用户账号4','用户姓名4','2024-04-14 15:19:49','评价内容4'),(105,'2024-04-14 07:19:49','订单编号5','拍摄主题5','2024-04-14','拍摄地点5','摄影师姓名5','服务内容5',5,'2024-04-14 15:19:49','file/dingdanpingjiaTupian5.jpg,file/dingdanpingjiaTupian6.jpg,file/dingdanpingjiaTupian7.jpg','用户账号5','用户姓名5','2024-04-14 15:19:49','评价内容5'),(106,'2024-04-14 07:19:49','订单编号6','拍摄主题6','2024-04-14','拍摄地点6','摄影师姓名6','服务内容6',6,'2024-04-14 15:19:49','file/dingdanpingjiaTupian6.jpg,file/dingdanpingjiaTupian7.jpg,file/dingdanpingjiaTupian8.jpg','用户账号6','用户姓名6','2024-04-14 15:19:49','评价内容6');
/*!40000 ALTER TABLE `dingdanpingjia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dingdanquxiao`
--

DROP TABLE IF EXISTS `dingdanquxiao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dingdanquxiao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `paishezhuti` varchar(200) DEFAULT NULL COMMENT '拍摄主题',
  `yingyeshijian` date DEFAULT NULL COMMENT '营业时间',
  `paishedidian` varchar(200) DEFAULT NULL COMMENT '拍摄地点',
  `sheyingshixingming` varchar(200) DEFAULT NULL COMMENT '摄影师姓名',
  `fuwuneirong` longtext COMMENT '服务内容',
  `jiage` double DEFAULT NULL COMMENT '价格',
  `jiaofushijian` datetime DEFAULT NULL COMMENT '交付时间',
  `tupian` longtext COMMENT '图片',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `quxiaoshijian` datetime DEFAULT NULL COMMENT '取消时间',
  `quxiaoyuanyin` longtext COMMENT '取消原因',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8 COMMENT='订单取消';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dingdanquxiao`
--

LOCK TABLES `dingdanquxiao` WRITE;
/*!40000 ALTER TABLE `dingdanquxiao` DISABLE KEYS */;
INSERT INTO `dingdanquxiao` VALUES (111,'2024-04-14 07:19:49','拍摄主题1','2024-04-14','拍摄地点1','摄影师姓名1','服务内容1',1,'2024-04-14 15:19:49','file/dingdanquxiaoTupian1.jpg,file/dingdanquxiaoTupian2.jpg,file/dingdanquxiaoTupian3.jpg','用户账号1','用户姓名1','2024-04-14 15:19:49','取消原因1'),(112,'2024-04-14 07:19:49','拍摄主题2','2024-04-14','拍摄地点2','摄影师姓名2','服务内容2',2,'2024-04-14 15:19:49','file/dingdanquxiaoTupian2.jpg,file/dingdanquxiaoTupian3.jpg,file/dingdanquxiaoTupian4.jpg','用户账号2','用户姓名2','2024-04-14 15:19:49','取消原因2'),(113,'2024-04-14 07:19:49','拍摄主题3','2024-04-14','拍摄地点3','摄影师姓名3','服务内容3',3,'2024-04-14 15:19:49','file/dingdanquxiaoTupian3.jpg,file/dingdanquxiaoTupian4.jpg,file/dingdanquxiaoTupian5.jpg','用户账号3','用户姓名3','2024-04-14 15:19:49','取消原因3'),(114,'2024-04-14 07:19:49','拍摄主题4','2024-04-14','拍摄地点4','摄影师姓名4','服务内容4',4,'2024-04-14 15:19:49','file/dingdanquxiaoTupian4.jpg,file/dingdanquxiaoTupian5.jpg,file/dingdanquxiaoTupian6.jpg','用户账号4','用户姓名4','2024-04-14 15:19:49','取消原因4'),(115,'2024-04-14 07:19:49','拍摄主题5','2024-04-14','拍摄地点5','摄影师姓名5','服务内容5',5,'2024-04-14 15:19:49','file/dingdanquxiaoTupian5.jpg,file/dingdanquxiaoTupian6.jpg,file/dingdanquxiaoTupian7.jpg','用户账号5','用户姓名5','2024-04-14 15:19:49','取消原因5'),(116,'2024-04-14 07:19:49','拍摄主题6','2024-04-14','拍摄地点6','摄影师姓名6','服务内容6',6,'2024-04-14 15:19:49','file/dingdanquxiaoTupian6.jpg,file/dingdanquxiaoTupian7.jpg,file/dingdanquxiaoTupian8.jpg','用户账号6','用户姓名6','2024-04-14 15:19:49','取消原因6');
/*!40000 ALTER TABLE `dingdanquxiao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dingdanwancheng`
--

DROP TABLE IF EXISTS `dingdanwancheng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dingdanwancheng` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) DEFAULT NULL COMMENT '订单编号',
  `paishezhuti` varchar(200) DEFAULT NULL COMMENT '拍摄主题',
  `yingyeshijian` date DEFAULT NULL COMMENT '营业时间',
  `paishedidian` varchar(200) DEFAULT NULL COMMENT '拍摄地点',
  `sheyingshixingming` varchar(200) DEFAULT NULL COMMENT '摄影师姓名',
  `fuwuneirong` longtext COMMENT '服务内容',
  `jiage` double DEFAULT NULL COMMENT '价格',
  `jiaofushijian` datetime DEFAULT NULL COMMENT '交付时间',
  `tupian` longtext COMMENT '图片',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `wanchengshijian` datetime DEFAULT NULL COMMENT '完成时间',
  `dingdanzhuangtai` varchar(200) DEFAULT NULL COMMENT '订单状态',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=97 DEFAULT CHARSET=utf8 COMMENT='订单完成';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dingdanwancheng`
--

LOCK TABLES `dingdanwancheng` WRITE;
/*!40000 ALTER TABLE `dingdanwancheng` DISABLE KEYS */;
INSERT INTO `dingdanwancheng` VALUES (91,'2024-04-14 07:19:49','订单编号1','拍摄主题1','2024-04-14','拍摄地点1','摄影师姓名1','服务内容1',1,'2024-04-14 15:19:49','file/dingdanwanchengTupian1.jpg,file/dingdanwanchengTupian2.jpg,file/dingdanwanchengTupian3.jpg','用户账号1','用户姓名1','2024-04-14 15:19:49','已评价'),(92,'2024-04-14 07:19:49','订单编号2','拍摄主题2','2024-04-14','拍摄地点2','摄影师姓名2','服务内容2',2,'2024-04-14 15:19:49','file/dingdanwanchengTupian2.jpg,file/dingdanwanchengTupian3.jpg,file/dingdanwanchengTupian4.jpg','用户账号2','用户姓名2','2024-04-14 15:19:49','已评价'),(93,'2024-04-14 07:19:49','订单编号3','拍摄主题3','2024-04-14','拍摄地点3','摄影师姓名3','服务内容3',3,'2024-04-14 15:19:49','file/dingdanwanchengTupian3.jpg,file/dingdanwanchengTupian4.jpg,file/dingdanwanchengTupian5.jpg','用户账号3','用户姓名3','2024-04-14 15:19:49','已评价'),(94,'2024-04-14 07:19:49','订单编号4','拍摄主题4','2024-04-14','拍摄地点4','摄影师姓名4','服务内容4',4,'2024-04-14 15:19:49','file/dingdanwanchengTupian4.jpg,file/dingdanwanchengTupian5.jpg,file/dingdanwanchengTupian6.jpg','用户账号4','用户姓名4','2024-04-14 15:19:49','已评价'),(95,'2024-04-14 07:19:49','订单编号5','拍摄主题5','2024-04-14','拍摄地点5','摄影师姓名5','服务内容5',5,'2024-04-14 15:19:49','file/dingdanwanchengTupian5.jpg,file/dingdanwanchengTupian6.jpg,file/dingdanwanchengTupian7.jpg','用户账号5','用户姓名5','2024-04-14 15:19:49','已评价'),(96,'2024-04-14 07:19:49','订单编号6','拍摄主题6','2024-04-14','拍摄地点6','摄影师姓名6','服务内容6',6,'2024-04-14 15:19:49','file/dingdanwanchengTupian6.jpg,file/dingdanwanchengTupian7.jpg,file/dingdanwanchengTupian8.jpg','用户账号6','用户姓名6','2024-04-14 15:19:49','已评价');
/*!40000 ALTER TABLE `dingdanwancheng` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dingdanxinxi`
--

DROP TABLE IF EXISTS `dingdanxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dingdanxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `dingdanbianhao` varchar(200) DEFAULT NULL COMMENT '订单编号',
  `paishezhuti` varchar(200) DEFAULT NULL COMMENT '拍摄主题',
  `yingyeshijian` date DEFAULT NULL COMMENT '营业时间',
  `paishedidian` varchar(200) DEFAULT NULL COMMENT '拍摄地点',
  `sheyingshixingming` varchar(200) DEFAULT NULL COMMENT '摄影师姓名',
  `fuwuneirong` longtext COMMENT '服务内容',
  `jiage` double DEFAULT NULL COMMENT '价格',
  `jiaofushijian` datetime DEFAULT NULL COMMENT '交付时间',
  `tupian` longtext COMMENT '图片',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `dingdanzhuangtai` varchar(200) DEFAULT NULL COMMENT '订单状态',
  `xiadanshijian` datetime DEFAULT NULL COMMENT '下单时间',
  `ispay` varchar(200) DEFAULT NULL COMMENT '是否支付',
  `zhuangtai` varchar(200) DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`),
  UNIQUE KEY `dingdanbianhao` (`dingdanbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8 COMMENT='订单信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dingdanxinxi`
--

LOCK TABLES `dingdanxinxi` WRITE;
/*!40000 ALTER TABLE `dingdanxinxi` DISABLE KEYS */;
INSERT INTO `dingdanxinxi` VALUES (81,'2024-04-14 07:19:48','1111111111','拍摄主题1','2024-04-14','拍摄地点1','摄影师姓名1','服务内容1',1,'2024-04-14 15:19:48','file/dingdanxinxiTupian1.jpg,file/dingdanxinxiTupian2.jpg,file/dingdanxinxiTupian3.jpg','用户账号1','用户姓名1','已完成','2024-04-14 15:19:48','未支付','已取消订单'),(82,'2024-04-14 07:19:48','2222222222','拍摄主题2','2024-04-14','拍摄地点2','摄影师姓名2','服务内容2',2,'2024-04-14 15:19:48','file/dingdanxinxiTupian2.jpg,file/dingdanxinxiTupian3.jpg,file/dingdanxinxiTupian4.jpg','用户账号2','用户姓名2','已完成','2024-04-14 15:19:48','未支付','已取消订单'),(83,'2024-04-14 07:19:48','3333333333','拍摄主题3','2024-04-14','拍摄地点3','摄影师姓名3','服务内容3',3,'2024-04-14 15:19:48','file/dingdanxinxiTupian3.jpg,file/dingdanxinxiTupian4.jpg,file/dingdanxinxiTupian5.jpg','用户账号3','用户姓名3','已完成','2024-04-14 15:19:48','未支付','已取消订单'),(84,'2024-04-14 07:19:48','4444444444','拍摄主题4','2024-04-14','拍摄地点4','摄影师姓名4','服务内容4',4,'2024-04-14 15:19:48','file/dingdanxinxiTupian4.jpg,file/dingdanxinxiTupian5.jpg,file/dingdanxinxiTupian6.jpg','用户账号4','用户姓名4','已完成','2024-04-14 15:19:48','未支付','已取消订单'),(85,'2024-04-14 07:19:48','5555555555','拍摄主题5','2024-04-14','拍摄地点5','摄影师姓名5','服务内容5',5,'2024-04-14 15:19:48','file/dingdanxinxiTupian5.jpg,file/dingdanxinxiTupian6.jpg,file/dingdanxinxiTupian7.jpg','用户账号5','用户姓名5','已完成','2024-04-14 15:19:48','未支付','已取消订单'),(86,'2024-04-14 07:19:49','6666666666','拍摄主题6','2024-04-14','拍摄地点6','摄影师姓名6','服务内容6',6,'2024-04-14 15:19:49','file/dingdanxinxiTupian6.jpg,file/dingdanxinxiTupian7.jpg,file/dingdanxinxiTupian8.jpg','用户账号6','用户姓名6','已完成','2024-04-14 15:19:49','未支付','已取消订单');
/*!40000 ALTER TABLE `dingdanxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussdongtaixinxi`
--

DROP TABLE IF EXISTS `discussdongtaixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discussdongtaixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) NOT NULL COMMENT '关联表id',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `avatarurl` longtext COMMENT '头像',
  `nickname` varchar(200) DEFAULT NULL COMMENT '用户名',
  `content` longtext NOT NULL COMMENT '评论内容',
  `reply` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='动态信息评论表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussdongtaixinxi`
--

LOCK TABLES `discussdongtaixinxi` WRITE;
/*!40000 ALTER TABLE `discussdongtaixinxi` DISABLE KEYS */;
/*!40000 ALTER TABLE `discussdongtaixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dongtaixinxi`
--

DROP TABLE IF EXISTS `dongtaixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dongtaixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `biaoti` varchar(200) NOT NULL COMMENT '标题',
  `tupian` longtext COMMENT '图片',
  `jianjie` longtext COMMENT '简介',
  `neirong` varchar(200) DEFAULT NULL COMMENT '内容',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `faburiqi` datetime NOT NULL COMMENT '发布日期',
  `thumbsupnum` int(11) DEFAULT NULL COMMENT '赞',
  `crazilynum` int(11) DEFAULT NULL COMMENT '踩',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8 COMMENT='动态信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dongtaixinxi`
--

LOCK TABLES `dongtaixinxi` WRITE;
/*!40000 ALTER TABLE `dongtaixinxi` DISABLE KEYS */;
INSERT INTO `dongtaixinxi` VALUES (41,'2024-04-14 07:19:48','标题1','file/dongtaixinxiTupian1.jpg,file/dongtaixinxiTupian2.jpg,file/dongtaixinxiTupian3.jpg','简介1','内容1','用户账号1','用户姓名1','2024-04-14 15:19:48',1,1),(42,'2024-04-14 07:19:48','标题2','file/dongtaixinxiTupian2.jpg,file/dongtaixinxiTupian3.jpg,file/dongtaixinxiTupian4.jpg','简介2','内容2','用户账号2','用户姓名2','2024-04-14 15:19:48',2,2),(43,'2024-04-14 07:19:48','标题3','file/dongtaixinxiTupian3.jpg,file/dongtaixinxiTupian4.jpg,file/dongtaixinxiTupian5.jpg','简介3','内容3','用户账号3','用户姓名3','2024-04-14 15:19:48',3,3),(44,'2024-04-14 07:19:48','标题4','file/dongtaixinxiTupian4.jpg,file/dongtaixinxiTupian5.jpg,file/dongtaixinxiTupian6.jpg','简介4','内容4','用户账号4','用户姓名4','2024-04-14 15:19:48',4,4),(45,'2024-04-14 07:19:48','标题5','file/dongtaixinxiTupian5.jpg,file/dongtaixinxiTupian6.jpg,file/dongtaixinxiTupian7.jpg','简介5','内容5','用户账号5','用户姓名5','2024-04-14 15:19:48',5,5),(46,'2024-04-14 07:19:48','标题6','file/dongtaixinxiTupian6.jpg,file/dongtaixinxiTupian7.jpg,file/dongtaixinxiTupian8.jpg','简介6','内容6','用户账号6','用户姓名6','2024-04-14 15:19:48',6,6);
/*!40000 ALTER TABLE `dongtaixinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fankuixinxi`
--

DROP TABLE IF EXISTS `fankuixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fankuixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) DEFAULT NULL COMMENT '用户账号',
  `yonghuxingming` varchar(200) DEFAULT NULL COMMENT '用户姓名',
  `fankuibiaoti` varchar(200) NOT NULL COMMENT '反馈标题',
  `fankuineirong` longtext NOT NULL COMMENT '反馈内容',
  `fankuishijian` datetime DEFAULT NULL COMMENT '反馈时间',
  `sfsh` varchar(200) DEFAULT NULL COMMENT '是否审核',
  `shhf` longtext COMMENT '回复内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8 COMMENT='反馈信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fankuixinxi`
--

LOCK TABLES `fankuixinxi` WRITE;
/*!40000 ALTER TABLE `fankuixinxi` DISABLE KEYS */;
INSERT INTO `fankuixinxi` VALUES (61,'2024-04-14 07:19:48','用户账号1','用户姓名1','反馈标题1','反馈内容1','2024-04-14 15:19:48','是',''),(62,'2024-04-14 07:19:48','用户账号2','用户姓名2','反馈标题2','反馈内容2','2024-04-14 15:19:48','是',''),(63,'2024-04-14 07:19:48','用户账号3','用户姓名3','反馈标题3','反馈内容3','2024-04-14 15:19:48','是',''),(64,'2024-04-14 07:19:48','用户账号4','用户姓名4','反馈标题4','反馈内容4','2024-04-14 15:19:48','是',''),(65,'2024-04-14 07:19:48','用户账号5','用户姓名5','反馈标题5','反馈内容5','2024-04-14 15:19:48','是',''),(66,'2024-04-14 07:19:48','用户账号6','用户姓名6','反馈标题6','反馈内容6','2024-04-14 15:19:48','是','');
/*!40000 ALTER TABLE `fankuixinxi` ENABLE KEYS */;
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
INSERT INTO `menu` VALUES (1,'2024-04-14 07:19:49','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-news\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"管理员\",\"menuJump\":\"列表\",\"tableName\":\"users\"}],\"fontClass\":\"icon-common22\",\"menu\":\"管理员管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common23\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xee05;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"用户\",\"menuJump\":\"列表\",\"tableName\":\"yonghu\"}],\"fontClass\":\"icon-user4\",\"menu\":\"用户管理\",\"unicode\":\"&#xef9a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"动态信息\",\"menuJump\":\"列表\",\"tableName\":\"dongtaixinxi\"}],\"fontClass\":\"icon-common33\",\"menu\":\"动态信息管理\",\"unicode\":\"&#xee6a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"反馈信息\",\"menuJump\":\"列表\",\"tableName\":\"fankuixinxi\"}],\"fontClass\":\"icon-common35\",\"menu\":\"反馈信息管理\",\"unicode\":\"&#xee8c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-qrcode\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"约拍信息\",\"menuJump\":\"列表\",\"tableName\":\"yuepaixinxi\"}],\"fontClass\":\"icon-common35\",\"menu\":\"约拍信息管理\",\"unicode\":\"&#xee8c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"完成\"],\"menu\":\"订单信息\",\"menuJump\":\"列表\",\"tableName\":\"dingdanxinxi\"},{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"订单完成\",\"menuJump\":\"列表\",\"tableName\":\"dingdanwancheng\"},{\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"订单评价\",\"menuJump\":\"列表\",\"tableName\":\"dingdanpingjia\"},{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"订单取消\",\"menuJump\":\"列表\",\"tableName\":\"dingdanquxiao\"}],\"fontClass\":\"icon-common37\",\"menu\":\"订单信息管理\",\"unicode\":\"&#xeea4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"客服聊天\",\"menuJump\":\"列表\",\"tableName\":\"chat\"}],\"fontClass\":\"icon-common36\",\"menu\":\"客服聊天管理\",\"unicode\":\"&#xee9f;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common16\",\"menu\":\"公告信息\",\"unicode\":\"&#xedfd;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"下单\"],\"menu\":\"约拍信息\",\"menuJump\":\"列表\",\"tableName\":\"yuepaixinxi\"}],\"menu\":\"约拍信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看评论\"],\"menu\":\"动态信息\",\"menuJump\":\"列表\",\"tableName\":\"dongtaixinxi\"}],\"menu\":\"动态信息管理\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-present\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"查看评论\"],\"menu\":\"动态信息\",\"menuJump\":\"列表\",\"tableName\":\"dongtaixinxi\"}],\"fontClass\":\"icon-common33\",\"menu\":\"动态信息管理\",\"unicode\":\"&#xee6a;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-copy\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"反馈信息\",\"menuJump\":\"列表\",\"tableName\":\"fankuixinxi\"}],\"fontClass\":\"icon-common35\",\"menu\":\"反馈信息管理\",\"unicode\":\"&#xee8c;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goods\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"支付\",\"取消订单\"],\"menu\":\"订单信息\",\"menuJump\":\"列表\",\"tableName\":\"dingdanxinxi\"},{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\",\"删除\",\"修改\",\"评价\"],\"menu\":\"订单完成\",\"menuJump\":\"列表\",\"tableName\":\"dingdanwancheng\"},{\"appFrontIcon\":\"cuIcon-send\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"订单评价\",\"menuJump\":\"列表\",\"tableName\":\"dingdanpingjia\"},{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\",\"修改\",\"删除\"],\"menu\":\"订单取消\",\"menuJump\":\"列表\",\"tableName\":\"dingdanquxiao\"}],\"fontClass\":\"icon-common37\",\"menu\":\"订单信息管理\",\"unicode\":\"&#xeea4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"客服聊天\",\"menuJump\":\"列表\",\"tableName\":\"chat\"}],\"fontClass\":\"icon-common36\",\"menu\":\"客服聊天管理\",\"unicode\":\"&#xee9f;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-vipcard\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common15\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xedfc;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"下单\"],\"menu\":\"约拍信息\",\"menuJump\":\"列表\",\"tableName\":\"yuepaixinxi\"}],\"menu\":\"约拍信息管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-full\",\"buttons\":[\"查看评论\"],\"menu\":\"动态信息\",\"menuJump\":\"列表\",\"tableName\":\"dongtaixinxi\"}],\"menu\":\"动态信息管理\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"用户\",\"tableName\":\"yonghu\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=127 DEFAULT CHARSET=utf8 COMMENT='公告信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (121,'2024-04-14 07:19:49','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(122,'2024-04-14 07:19:49','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(123,'2024-04-14 07:19:49','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(124,'2024-04-14 07:19:49','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(125,'2024-04-14 07:19:49','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(126,'2024-04-14 07:19:49','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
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
INSERT INTO `users` VALUES (1,'2024-04-14 07:19:49','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yonghu`
--

DROP TABLE IF EXISTS `yonghu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yonghu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `yonghuzhanghao` varchar(200) NOT NULL COMMENT '用户账号',
  `yonghumima` varchar(200) NOT NULL COMMENT '用户密码',
  `yonghuxingming` varchar(200) NOT NULL COMMENT '用户姓名',
  `touxiang` longtext COMMENT '头像',
  `xingbie` varchar(200) DEFAULT NULL COMMENT '性别',
  `shoujihaoma` varchar(200) DEFAULT NULL COMMENT '手机号码',
  PRIMARY KEY (`id`),
  UNIQUE KEY `yonghuzhanghao` (`yonghuzhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8 COMMENT='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yonghu`
--

LOCK TABLES `yonghu` WRITE;
/*!40000 ALTER TABLE `yonghu` DISABLE KEYS */;
INSERT INTO `yonghu` VALUES (31,'2024-04-14 07:19:48','用户账号1','123456','用户姓名1','file/yonghuTouxiang1.jpg','男','19819881111'),(32,'2024-04-14 07:19:48','用户账号2','123456','用户姓名2','file/yonghuTouxiang2.jpg','男','19819881112'),(33,'2024-04-14 07:19:48','用户账号3','123456','用户姓名3','file/yonghuTouxiang3.jpg','男','19819881113'),(34,'2024-04-14 07:19:48','用户账号4','123456','用户姓名4','file/yonghuTouxiang4.jpg','男','19819881114'),(35,'2024-04-14 07:19:48','用户账号5','123456','用户姓名5','file/yonghuTouxiang5.jpg','男','19819881115'),(36,'2024-04-14 07:19:48','用户账号6','123456','用户姓名6','file/yonghuTouxiang6.jpg','男','19819881116');
/*!40000 ALTER TABLE `yonghu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yuepaixinxi`
--

DROP TABLE IF EXISTS `yuepaixinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yuepaixinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `paishezhuti` varchar(200) DEFAULT NULL COMMENT '拍摄主题',
  `yingyeshijian` date DEFAULT NULL COMMENT '营业时间',
  `paishedidian` varchar(200) DEFAULT NULL COMMENT '拍摄地点',
  `sheyingshixingming` varchar(200) DEFAULT NULL COMMENT '摄影师姓名',
  `fuwuneirong` longtext COMMENT '服务内容',
  `lianxifangshi` varchar(200) DEFAULT NULL COMMENT '联系方式',
  `jiage` double DEFAULT NULL COMMENT '价格',
  `jiaofushijian` datetime DEFAULT NULL COMMENT '交付时间',
  `zhuyishixiang` longtext COMMENT '注意事项',
  `tupian` longtext COMMENT '图片',
  `clicktime` datetime DEFAULT NULL COMMENT '最近点击时间',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8 COMMENT='约拍信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yuepaixinxi`
--

LOCK TABLES `yuepaixinxi` WRITE;
/*!40000 ALTER TABLE `yuepaixinxi` DISABLE KEYS */;
INSERT INTO `yuepaixinxi` VALUES (71,'2024-04-14 07:19:48','拍摄主题1','2024-04-14','拍摄地点1','摄影师姓名1','服务内容1','19819881111',1,'2024-04-14 15:19:48','注意事项1','file/yuepaixinxiTupian1.jpg,file/yuepaixinxiTupian2.jpg,file/yuepaixinxiTupian3.jpg','2024-04-14 15:19:48',1),(72,'2024-04-14 07:19:48','拍摄主题2','2024-04-14','拍摄地点2','摄影师姓名2','服务内容2','19819881112',2,'2024-04-14 15:19:48','注意事项2','file/yuepaixinxiTupian2.jpg,file/yuepaixinxiTupian3.jpg,file/yuepaixinxiTupian4.jpg','2024-04-14 15:19:48',2),(73,'2024-04-14 07:19:48','拍摄主题3','2024-04-14','拍摄地点3','摄影师姓名3','服务内容3','19819881113',3,'2024-04-14 15:19:48','注意事项3','file/yuepaixinxiTupian3.jpg,file/yuepaixinxiTupian4.jpg,file/yuepaixinxiTupian5.jpg','2024-04-14 15:19:48',3),(74,'2024-04-14 07:19:48','拍摄主题4','2024-04-14','拍摄地点4','摄影师姓名4','服务内容4','19819881114',4,'2024-04-14 15:19:48','注意事项4','file/yuepaixinxiTupian4.jpg,file/yuepaixinxiTupian5.jpg,file/yuepaixinxiTupian6.jpg','2024-04-14 15:19:48',4),(75,'2024-04-14 07:19:48','拍摄主题5','2024-04-14','拍摄地点5','摄影师姓名5','服务内容5','19819881115',5,'2024-04-14 15:19:48','注意事项5','file/yuepaixinxiTupian5.jpg,file/yuepaixinxiTupian6.jpg,file/yuepaixinxiTupian7.jpg','2024-04-14 15:19:48',5),(76,'2024-04-14 07:19:48','拍摄主题6','2024-04-14','拍摄地点6','摄影师姓名6','服务内容6','19819881116',6,'2024-04-14 15:19:48','注意事项6','file/yuepaixinxiTupian6.jpg,file/yuepaixinxiTupian7.jpg,file/yuepaixinxiTupian8.jpg','2024-04-14 15:19:48',6);
/*!40000 ALTER TABLE `yuepaixinxi` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-04-16 16:22:35
