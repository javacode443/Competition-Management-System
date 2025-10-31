	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import xuesheng from '@/views/xuesheng/list'
	import xinwenzixun from '@/views/xinwenzixun/list'
	import jingsaixiangmu from '@/views/jingsaixiangmu/list'
	import jingsaixiangmushenqing from '@/views/jingsaixiangmushenqing/list'
	import jiaoshi from '@/views/jiaoshi/list'
	import jingsaijieguo from '@/views/jingsaijieguo/list'
	import config from '@/views/config/list'
	import users from '@/views/users/list'
	import jiaoshiRegister from '@/views/jiaoshi/register'
	import jiaoshiCenter from '@/views/jiaoshi/center'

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
			path: '/jiaoshiCenter',
			name: '教师个人中心',
			component: jiaoshiCenter
		}
		,{
			path: '/xuesheng',
			name: '学生',
			component: xuesheng
		}
		,{
			path: '/xinwenzixun',
			name: '新闻资讯',
			component: xinwenzixun
		}
		,{
			path: '/jingsaixiangmu',
			name: '竞赛项目',
			component: jingsaixiangmu
		}
		,{
			path: '/jingsaixiangmushenqing',
			name: '竞赛项目申请',
			component: jingsaixiangmushenqing
		}
		,{
			path: '/jiaoshi',
			name: '教师',
			component: jiaoshi
		}
		,{
			path: '/jingsaijieguo',
			name: '竞赛结果',
			component: jingsaijieguo
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		]
	},
	{
		path: '/jiaoshiRegister',
		name: '教师注册',
		component: jiaoshiRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
