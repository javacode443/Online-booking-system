	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import dingdanquxiao from '@/views/dingdanquxiao/list'
	import dingdanpingjia from '@/views/dingdanpingjia/list'
	import dingdanxinxi from '@/views/dingdanxinxi/list'
	import fankuixinxi from '@/views/fankuixinxi/list'
	import storeup from '@/views/storeup/list'
	import users from '@/views/users/list'
	import dingdanwancheng from '@/views/dingdanwancheng/list'
	import discussdongtaixinxi from '@/views/discussdongtaixinxi/list'
	import dongtaixinxi from '@/views/dongtaixinxi/list'
	import yonghu from '@/views/yonghu/list'
	import chat from '@/views/chat/list'
	import config from '@/views/config/list'
	import yuepaixinxi from '@/views/yuepaixinxi/list'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/news',
			name: '公告信息',
			component: news
		}
		,{
			path: '/dingdanquxiao',
			name: '订单取消',
			component: dingdanquxiao
		}
		,{
			path: '/dingdanpingjia',
			name: '订单评价',
			component: dingdanpingjia
		}
		,{
			path: '/dingdanxinxi',
			name: '订单信息',
			component: dingdanxinxi
		}
		,{
			path: '/fankuixinxi',
			name: '反馈信息',
			component: fankuixinxi
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		,{
			path: '/dingdanwancheng',
			name: '订单完成',
			component: dingdanwancheng
		}
		,{
			path: '/discussdongtaixinxi',
			name: '动态信息评论',
			component: discussdongtaixinxi
		}
		,{
			path: '/dongtaixinxi',
			name: '动态信息',
			component: dongtaixinxi
		}
		,{
			path: '/yonghu',
			name: '用户',
			component: yonghu
		}
		,{
			path: '/chat',
			name: '客服聊天',
			component: chat
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/yuepaixinxi',
			name: '约拍信息',
			component: yuepaixinxi
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
