# Skills de Charlie con prefijo charlie- (para tener ambos paquetes)
rm -rf /tmp/charlie-skills-src
if git clone -q --depth 1 https://github.com/charlie947/social-media-skills /tmp/charlie-skills-src; then
  mkdir -p /root/.claude/skills
  for d in /tmp/charlie-skills-src/skills/*/; do
    n=$(basename "$d")
    mkdir -p "/root/.claude/skills/charlie-$n"
    cp -rT "$d" "/root/.claude/skills/charlie-$n"
    sed -i "0,/^name: .*/s//name: charlie-$n/" "/root/.claude/skills/charlie-$n/SKILL.md"
  done
fi
rm -rf /tmp/charlie-skills-src
# Marketing skills de coreyhaines31 (35 relevantes para Conecta ND)
S="social product-marketing content-strategy copywriting copy-editing emails sms"
S="$S community-marketing events lead-magnets offers marketing-plan marketing-ideas"
S="$S marketing-loops marketing-psychology analytics ai-seo seo-audit image video"
S="$S ad-creative ads influencer-marketing co-marketing referrals customer-research"
S="$S public-relations sales-enablement cro launch ab-testing competitor-profiling"
S="$S cold-email popups site-architecture"
A=""; for s in $S; do A="$A --skill $s"; done
(cd /home/user && npx -y skills add coreyhaines31/marketingskills $A -y) >/dev/null 2>&1 || true
# Plugins: instagram-agent, hyperframes, last30days, claude-video-vision
M="Jakeschincariol/instagram-agent-skill heygen-com/hyperframes"
M="$M mvanhorn/last30days-skill jordanrendric/claude-video-vision"
for m in $M; do claude plugin marketplace add "$m" >/dev/null 2>&1 || true; done
P="instagram-agent@instagram-agent-skill hyperframes@hyperframes"
P="$P last30days@last30days-skill claude-video-vision@claude-video-vision"
for p in $P; do claude plugin install "$p" >/dev/null 2>&1 || true; done
# claude-banana y su agente prompt-architect
B=/root/.claude/plugins/claude-banana
rm -rf "$B"; if git clone -q --depth 1 https://github.com/Hainrixz/claude-banana "$B"; then
  mkdir -p /root/.claude/agents
  sed -e "s#knowledge/#$B/knowledge/#g; s#templates/#$B/templates/#g" \
    "$B/.claude/agents/prompt-architect.md" > /root/.claude/agents/prompt-architect.md
fi
# MCP de Apify (el token real lo inyecta el proxy)
claude mcp add -s user apify -e APIFY_TOKEN=placeholder -- npx -y @apify/actors-mcp-server >/dev/null 2>&1 || true
true
