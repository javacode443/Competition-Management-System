import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import xueshengList from '@/views/pages/xuesheng/list'
import xueshengDetail from '@/views/pages/xuesheng/formModel'
import xueshengAdd from '@/views/pages/xuesheng/formAdd'
import xueshengRegister from '@/views/pages/xuesheng/register'
import xueshengCenter from '@/views/pages/xuesheng/center'
import jiaoshiList from '@/views/pages/jiaoshi/list'
import jiaoshiDetail from '@/views/pages/jiaoshi/formModel'
import jiaoshiAdd from '@/views/pages/jiaoshi/formAdd'
import jingsaixiangmuList from '@/views/pages/jingsaixiangmu/list'
import jingsaixiangmuDetail from '@/views/pages/jingsaixiangmu/formModel'
import jingsaixiangmuAdd from '@/views/pages/jingsaixiangmu/formAdd'
import jingsaixiangmushenqingList from '@/views/pages/jingsaixiangmushenqing/list'
import jingsaixiangmushenqingDetail from '@/views/pages/jingsaixiangmushenqing/formModel'
import jingsaixiangmushenqingAdd from '@/views/pages/jingsaixiangmushenqing/formAdd'
import jingsaijieguoList from '@/views/pages/jingsaijieguo/list'
import jingsaijieguoDetail from '@/views/pages/jingsaijieguo/formModel'
import jingsaijieguoAdd from '@/views/pages/jingsaijieguo/formAdd'
import xinwenzixunList from '@/views/pages/xinwenzixun/list'
import xinwenzixunDetail from '@/views/pages/xinwenzixun/formModel'
import xinwenzixunAdd from '@/views/pages/xinwenzixun/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'xueshengList',
			component: xueshengList
		}, {
			path: 'xueshengDetail',
			component: xueshengDetail
		}, {
			path: 'xueshengAdd',
			component: xueshengAdd
		}
		, {
			path: 'xueshengCenter',
			component: xueshengCenter
		}
		, {
			path: 'jiaoshiList',
			component: jiaoshiList
		}, {
			path: 'jiaoshiDetail',
			component: jiaoshiDetail
		}, {
			path: 'jiaoshiAdd',
			component: jiaoshiAdd
		}
		, {
			path: 'jingsaixiangmuList',
			component: jingsaixiangmuList
		}, {
			path: 'jingsaixiangmuDetail',
			component: jingsaixiangmuDetail
		}, {
			path: 'jingsaixiangmuAdd',
			component: jingsaixiangmuAdd
		}
		, {
			path: 'jingsaixiangmushenqingList',
			component: jingsaixiangmushenqingList
		}, {
			path: 'jingsaixiangmushenqingDetail',
			component: jingsaixiangmushenqingDetail
		}, {
			path: 'jingsaixiangmushenqingAdd',
			component: jingsaixiangmushenqingAdd
		}
		, {
			path: 'jingsaijieguoList',
			component: jingsaijieguoList
		}, {
			path: 'jingsaijieguoDetail',
			component: jingsaijieguoDetail
		}, {
			path: 'jingsaijieguoAdd',
			component: jingsaijieguoAdd
		}
		, {
			path: 'xinwenzixunList',
			component: xinwenzixunList
		}, {
			path: 'xinwenzixunDetail',
			component: xinwenzixunDetail
		}, {
			path: 'xinwenzixunAdd',
			component: xinwenzixunAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/xueshengRegister',
		component: xueshengRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
