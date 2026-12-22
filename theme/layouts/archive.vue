<script>
import SiteFooter from '../components/Footer.vue'
import SiteHeader from '../components/Header.vue'
import { date, head } from '../utils'

export default {
  components: {
    SiteHeader,
    SiteFooter,
  },
  props: ['page'],
  head() {
    return head(this)
  },
  methods: {
    date,
  },
}
</script>

<template>
  <div class="main-container">
    <SiteHeader />
    <main>
      <div class="page-content" role="main">
        <div>
          <header class="page-header">
            <section class="page-head-content">
              <h1 class="page-title">
                {{ page.title }}
              </h1>
            </section>
          </header>
          <section class="page-body">
            <ul>
              <li
                v-for="post in page.posts"
                :key="post.attributes.permalink"
              >
                <time class="post-date" :datetime="post.attributes.createdAt">
                  {{ date(post.attributes.createdAt, '{YYYY}-{Mo}-{DD}') }}
                </time>
                <saber-link
                  class="post-title"
                  :to="post.attributes.permalink"
                  :title="post.attributes.title"
                >
                  {{ post.attributes.title || post.attributes.permalink }}
                </saber-link>
              </li>
            </ul>
            <nav
              v-if="page.pagination && page.pagination.total > 1"
              class="archive-pagination"
              aria-label="Blog pages"
            >
              <saber-link
                v-if="page.pagination.hasNext"
                :to="page.pagination.nextLink"
                rel="prev"
              >
                Newer posts
              </saber-link>
              <span class="archive-page-count">
                Page {{ page.pagination.current }} of {{ page.pagination.total }}
              </span>
              <saber-link
                v-if="page.pagination.hasPrev"
                :to="page.pagination.prevLink"
                rel="next"
              >
                Older posts
              </saber-link>
            </nav>
          </section>
        </div>
      </div>
      <SiteFooter />
    </main>
  </div>
</template>

<style scoped>
ul {
  list-style-type: none!important;
  padding-left: 0!important;
}
ul li {
  margin-bottom: var(--gap-s);
}
.post-date {
  color: var(--color-text-secondary);
}
.post-title {
  margin-left: var(--gap-s);
}
.archive-pagination {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: var(--gap-m);
  margin-top: var(--gap-l);
}
.archive-pagination a {
  text-decoration: underline;
}
.archive-page-count {
  color: var(--color-text-secondary);
}
/* <= 480px */
@media screen and (max-width: 480px) {
  ul li {
    margin-bottom: var(--gap-m);
  }
  .post-date {
    display: block;
    width: 100%;
  }
  .post-title {
    margin-left: 0;
  }
}
</style>
