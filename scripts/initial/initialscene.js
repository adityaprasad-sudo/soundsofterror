import * as THREE from 'three';
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';
import { DRACOLoader } from 'three/addons/loaders/DRACOLoader.js';
import { EXRLoader } from 'three/addons/loaders/EXRLoader.js';
const scene = new THREE.Scene()
scene.background = new THREE.Color(0xffffff)
const camera = new THREE.PerspectiveCamera(45, window.innerWidth / window.innerHeight, 0.01, 1000)
camera.position.set(1,1,0)
const forestmodel = '../../assets/forest/output.glb'
const carmodel = '../../assets/carmodels/fincar2.glb'
const hdrloader = new EXRLoader()
const hdrpath = '../../assets/hdris/hdr.exr'
const draco = new DRACOLoader()
draco.setDecoderPath('https://unpkg.com/three@0.170.0/examples/jsm/libs/draco/gltf/')
const gltf = new GLTFLoader()
gltf.setDRACOLoader(draco)
gltf.load(
    forestmodel,
    (gltf) =>{
        const model = gltf.scene
        scene.add(model)
    }
)

gltf.load(
    carmodel,
    (gltf) =>{
        const model = gltf.scene
        scene.add(model)
        model.position.set(1,0.80,-0.5)
        model.scale.set(0.04,0.04, 0.04)
    }
)

hdrloader.load(
 hdrpath,
 (tex) =>{
    tex.mapping = THREE.EquirectangularReflectionMapping;
    scene.environment = tex
    scene.background = tex
 },
 undefined,
 () => {
    const pmrem = new THREE.PMREMGenerator(renderer)
    scene.environment = pmrem.fromScene(new RoomEnvironment(), 0.04).texture
    pmrem.dispose()
 }
)
const renderer = new THREE.WebGLRenderer({ antialias: true })
renderer.setSize(window.innerWidth, window.innerHeight)
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2))
renderer.toneMapping = THREE.ACESFilmicToneMapping
renderer.toneMappingExposure = 1
document.body.appendChild(renderer.domElement)
function animate(){
    requestAnimationFrame(animate)
    renderer.render(scene, camera)
}
window.addEventListener('resize', () => {
    camera.aspect = window.innerWidth / window.innerHeight
    camera.updateProjectionMatrix()
    renderer.setSize(window.innerWidth, window.innerHeight)
    renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2))
    renderer.toneMapping = THREE.ACESFilmicToneMapping
    renderer.toneMappingExposure = 1
})

animate()
