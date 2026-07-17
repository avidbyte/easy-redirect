import { createRouter, createWebHistory } from 'vue-router'
import AdminView from '../views/AdminView.vue'
import NotFoundView from "@/views/NotFoundView.vue";
import i18n from "@/utils/i18n";

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'admin',
      component: AdminView,
    },
    {
      path: '/:pathMatch(.*)*',
      name: 'NotFound',
      component: NotFoundView,
    }

    // {
    //   path: '/about',
    //   name: 'about',
    //   // route level code-splitting
    //   // this generates a separate chunk (About.[hash].js) for this route
    //   // which is lazy-loaded when the route is visited.
    //   component: () => import('../views/AboutView.vue'),
    // },
  ],
})

router.afterEach((to) => {
  // 注意：i18n.global.t 是在组件外部调用翻译的标准方法
  const t = i18n.global.t;
  document.title = t("title");
})

export default router
